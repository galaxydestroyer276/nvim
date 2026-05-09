return {
    url = "https://github.com/monaqa/dial.nvim",
    event = "VeryLazy",
    keys = require("galaxydestroyer.keymaps.dial"),
    config = function()
        local augend = require("dial.augend")
        require("dial.config").augends:register_group({
            default = {
                augend.integer.alias.decimal,
                augend.integer.alias.hex,
                augend.constant.alias.en_weekday,
                augend.constant.alias.en_weekday_full,
                augend.constant.alias.bool,
                augend.constant.alias.Bool,
                augend.semver.alias.semver,
                augend.constant.new({
                    elements = { "and", "or" },
                    word = true,
                    cyclic = true,
                }),
                augend.constant.new({
                    elements = { "&&", "||" },
                    word = false,
                    cyclic = true,
                }),
            },
        })
        -- require("dial.config").augends:on_filetype({
        -- 	typescript = {
        -- 		augend.integer.alias.decimal,
        -- 		augend.integer.alias.hex,
        -- 		augend.constant.new({ elements = { "let", "const" } }),
        -- 	},
        -- })
    end,
}
