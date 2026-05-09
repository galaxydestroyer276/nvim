return {
    url = "https://github.com/nvim-telescope/telescope.nvim",
    tag = "v0.2.2",
    dependencies = {
        "nvim-lua/plenary.nvim",
        {
            url = "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
        },
    },
    keys = require("galaxydestroyer.keymaps.telescope"),
}
