return {
    url = "https://github.com/mason-org/mason-lspconfig.nvim",
    lazy = false,
    dependencies = {
        {
            url = "https://github.com/mason-org/mason.nvim",
            opts = {
                max_concurrent_installers = 3,
                pip = { upgrade_pip = true },
                ui = {
                    check_outdated_packages_on_open = false,
                },
            },
        },
        { url = "https://github.com/neovim/nvim-lspconfig" },
    },
    opts = {
        automatic_enable = false,
        ensure_installed = {
            -- Lua
            "lua_ls",
            "stylua",
            -- Python
            "jedi_language_server",
            "ruff",
            -- Fish Shell
            "fish_lsp",
        },
    },
}
