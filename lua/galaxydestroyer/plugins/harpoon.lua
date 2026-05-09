return {
    url = "https://github.com/ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = require("galaxydestroyer.keymaps.harpoon"),
    opts = {
        settings = {
            sync_on_ui_close = true,
        },
    },
}
