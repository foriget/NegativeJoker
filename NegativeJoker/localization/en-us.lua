return {
    descriptions = {
        Joker = {
            j_negjok_negative_joker = {
                name = "Negative Joker",
                text = {
                    "When {C:attention}Blind{} is selected,",
                    "transfers {C:dark_edition}Negative{} from a random",
                    "{C:attention}Joker{} to another editionless {C:attention}Joker{}",
                    "{C:inactive}(Cannot target self; {C:attention}#1#{C:inactive} left before self-destruct)",
                },
            },
            j_negjok_negative_joker_default_neg = {
                name = "Negative Joker",
                text = {
                    "Gains {C:dark_edition}Negative{} when obtained",
                    "When {C:attention}Blind{} is selected,",
                    "transfers {C:dark_edition}Negative{} from a random",
                    "{C:attention}Joker{} to another editionless {C:attention}Joker{}",
                    "{C:inactive}(Cannot target self; {C:attention}#1#{C:inactive} left before self-destruct)",
                },
            },
        },
    },
    misc = {
        dictionary = {
            k_negjok_transferred = "Transferred!",
            k_negjok_exhausted = "Spent!",
            negjok_cfg_default_negative = "Default Negative on Obtain",
            negjok_cfg_default_negative_info = {
                "When enabled, obtaining Negative Joker",
                "automatically grants it Negative edition.",
            },
        },
    },
}
