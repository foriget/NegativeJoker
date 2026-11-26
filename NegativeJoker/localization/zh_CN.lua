return {
    descriptions = {
        Joker = {
            j_negjok_negative_joker = {
                name = "负片小丑",
                text = {
                    "选择{C:attention}盲注{}时，随机将一张小丑牌的",
                    "{C:dark_edition}负片{}转移至另一张无版本小丑牌",
                    "{C:inactive}（不会转给自身，剩余 {C:attention}#1#{C:inactive} 次后销毁自身）",
                },
            },
            j_negjok_negative_joker_default_neg = {
                name = "负片小丑",
                text = {
                    "获得时默认附带{C:dark_edition}负片{}效果",
                    "选择{C:attention}盲注{}时，随机将一张小丑牌的",
                    "{C:dark_edition}负片{}转移至另一张无版本小丑牌",
                    "{C:inactive}（不会转给自身，剩余 {C:attention}#1#{C:inactive} 次后销毁自身）",
                },
            },
        },
    },
    misc = {
        dictionary = {
            k_negjok_transferred = "负片转移！",
            k_negjok_exhausted = "已耗尽！",
            negjok_cfg_default_negative = "获得时默认附带负片效果",
            negjok_cfg_default_negative_info = {
                "开启后，每次新获得「负片小丑」时",
                "会自动为其附加负片版本（不占小丑槽位）。",
            },
        },
    },
}
