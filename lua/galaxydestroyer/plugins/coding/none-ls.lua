return {
    url = "https://github.com/nvimtools/none-ls.nvim",
    dependencies = {
        { url = "https://github.com/nvim-lua/plenary.nvim" },
        { url = "https://github.com/nvimtools/none-ls-extras.nvim" },
    },
    lazy = false,
    config = function()
        local null_ls = require("null-ls")

        null_ls.setup({
            sources = {
                -- Lua
                null_ls.builtins.formatting.stylua,
                -- Python
                require("none-ls.diagnostics.ruff"),
                require("none-ls.formatting.ruff").with({
                    extra_args = { "--extend-select", "I" },
                }),
                require("none-ls.formatting.ruff_format"),
            },
        })
    end,
}
