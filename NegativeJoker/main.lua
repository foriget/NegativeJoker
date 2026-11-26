local nj_mod = SMODS.current_mod
nj_mod.config = nj_mod.config or { default_negative = false }

local JOKER_KEY = 'j_negjok_negative_joker'

-- Atlas for Negative Joker (71x95 at 1x, 142x190 at 2x)
SMODS.Atlas {
    key = 'negative_joker',
    path = 'j_negative_joker.png',
    px = 71,
    py = 95,
}

-- Mod configuration tab in the SMODS Mods menu
nj_mod.config_tab = function()
    return {
        n = G.UIT.ROOT,
        config = {
            align = 'cm',
            padding = 0.2,
            r = 0.1,
            minw = 7.5,
            minh = 3.2,
            colour = G.C.BLACK,
        },
        nodes = {
            {
                n = G.UIT.R,
                config = { align = 'cm', padding = 0.15 },
                nodes = {
                    create_toggle({
                        label = localize('negjok_cfg_default_negative'),
                        ref_table = nj_mod.config,
                        ref_value = 'default_negative',
                        info = localize('negjok_cfg_default_negative_info'),
                    }),
                },
            },
        },
    }
end

-- Helper: returns true if acquiring `card` right now will grant Negative edition
-- (used so the player can still buy/select Negative Joker at full Joker slots when the toggle is ON)
local function will_grant_default_negative(card)
    return nj_mod.config.default_negative
        and card
        and card.config
        and card.config.center
        and card.config.center.key == JOKER_KEY
        and not (card.edition and card.edition.negative)
        and card.ability
        and type(card.ability.extra) == 'table'
        and not card.ability.extra.initial_negative_applied
end

-- Hook buy/pack-select space checks once so Negative Joker can be bought/picked at full slots when toggle is ON
if not _G.__NEGJOK_SPACE_HOOKED then
    _G.__NEGJOK_SPACE_HOOKED = true

    local orig_check_for_buy_space = G.FUNCS.check_for_buy_space
    G.FUNCS.check_for_buy_space = function(card)
        if will_grant_default_negative(card) then
            return true
        end
        return orig_check_for_buy_space(card)
    end

    local orig_can_select_card = G.FUNCS.can_select_card
    G.FUNCS.can_select_card = function(e)
        local card = e and e.config and e.config.ref_table
        if will_grant_default_negative(card) then
            e.config.colour = G.C.GREEN
            e.config.button = 'use_card'
            return
        end
        return orig_can_select_card(e)
    end
end

SMODS.Joker {
    key = 'negative_joker',
    atlas = 'negative_joker',
    pos = { x = 0, y = 0 },
    rarity = 3, -- Rare
    cost = 8,
    unlocked = true,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = true,
    config = {
        extra = {
            transfers = 3,
            max_transfers = 3,
            initial_negative_applied = false,
        },
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
        local remaining = (card and card.ability and card.ability.extra and card.ability.extra.transfers) or 3
        return {
            key = nj_mod.config.default_negative and (self.key .. '_default_neg') or self.key,
            vars = { remaining },
        }
    end,

    add_to_deck = function(self, card, from_debuff)
        if not from_debuff
            and card.ability
            and type(card.ability.extra) == 'table'
            and not card.ability.extra.initial_negative_applied
        then
            card.ability.extra.initial_negative_applied = true
            if nj_mod.config.default_negative and not (card.edition and card.edition.negative) then
                card:set_edition('e_negative', true)
            end
        end
    end,

    calculate = function(self, card, context)
        if context.setting_blind and not context.blueprint and not card.getting_sliced then
            local extra = card.ability and card.ability.extra
            if not extra or (extra.transfers or 0) <= 0 then
                return
            end
            if not G.jokers or not G.jokers.cards then
                return
            end

            -- 1. Source candidates: any Joker with Negative edition (including self), not currently being destroyed
            local sources = {}
            for _, j in ipairs(G.jokers.cards) do
                if not j.getting_sliced and j.edition and j.edition.negative then
                    sources[#sources + 1] = j
                end
            end

            -- 2. Target candidates: any editionless Joker excluding self, not currently being destroyed
            local targets = {}
            for _, j in ipairs(G.jokers.cards) do
                if j ~= card and not j.getting_sliced and not j.edition then
                    targets[#targets + 1] = j
                end
            end

            -- If transfer conditions are not met, do nothing and do NOT consume a charge
            if #sources == 0 or #targets == 0 then
                return
            end

            -- Note: sources all have `edition.negative` and targets all have `not edition`,
            -- so `source_joker ~= target_joker` is guaranteed.
            local source_joker = pseudorandom_element(sources, pseudoseed('negjok_src'))
            local target_joker = pseudorandom_element(targets, pseudoseed('negjok_dst'))

            extra.transfers = extra.transfers - 1
            local will_destroy = extra.transfers <= 0

            -- Update editions synchronously (with delayed visual swap) so slot limits and
            -- multi-copy blind-select interactions remain consistent with zero race conditions.
            source_joker:set_edition(nil, false, false, true)
            target_joker:set_edition('e_negative', false, false, true)

            card_eval_status_text(card, 'extra', nil, nil, nil, {
                message = will_destroy and localize('k_negjok_exhausted') or localize('k_negjok_transferred'),
                colour = G.C.DARK_EDITION,
            })

            if will_destroy then
                SMODS.destroy_cards(card, { delay = 0.3 })
            end

            return nil, true
        end
    end,
}
