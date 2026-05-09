return {
    {
        url = "https://github.com/ellisonleao/gruvbox.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd([[colorscheme gruvbox]])
        end,
    },
    -- secondary themes
    -- {
    --     "folke/tokyonight.nvim",
    --     event = "VeryLazy",
    -- },
}
