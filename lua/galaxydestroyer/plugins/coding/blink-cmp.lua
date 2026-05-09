return {
    url = "https://github.com/saghen/blink.cmp",
    version = "1.*",
    dependencies = {
        url = "https://github.com/L3MON4D3/LuaSnip",
        version = "v2.*",
        dependencies = {
            url = "https://github.com/rafamadriz/friendly-snippets",
        },
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()
            require("luasnip.loaders.from_vscode").lazy_load({
                paths = {
                    vim.fn.stdpath("config") .. "/galaxydestroyer/snippets",
                },
            })
        end,
    },
    event = "InsertEnter",
    opts = {
        snippets = { preset = "luasnip" },
        sources = {
            default = { "lsp", "path", "snippets", "buffer" },
        },
        keymap = { preset = "default" },
        fuzzy = { implementation = "rust" },
        completion = {
            keyword={range='full'},
            list = { max_items = 32 },
            menu = {
                draw = {
                    treesitter = { "lsp" },
                    columns = {
                        { "kind_icon" },
                        { "label", "label_description", gap = 1 },
                        { "kind", gap = 1 },
                        { "source_id", gap = 1 },
                    },
                    components = {
                        source_id = {
                            width = { max = 4 },
                        },
                    },
                },
            },
            documentation = {
                auto_show = true,
                auto_show_delay_ms = 300,
            },
            ghost_text = { enabled = true },
        },
    },
}
