return {
    url = "https://github.com/stevearc/conform.nvim",
    dependencies = { "mason.nvim" },
    cmd = "ConformInfo",
    keys = {
        {
            "<leader>cF",
            function()
                require("conform").format()
            end,
            mode = { "n", "x" },
            desc = "[C]ode [F]ormat using conform",
        },
    },
    opts = {
        default_format_opts = {
            timeout_ms = 3000,
            async = false,
            lsp_format = "never",
        },
        formatters_by_ft = {
            -- Lua
            lua = { "stylua" },
            -- Python
            python = {
                "ruff_fix",
                "ruff_format",
                "ruff_organize_imports",
            },
        },
    },
}
