return {
    url = "https://github.com/nvimdev/indentmini.nvim",
    cmd = { "IndentToggle", "IndentEnable", "IndentDisable" },
    config = function()
        require("indentmini").setup({
            only_current = false,
            enabled = false,
            char = "▏",
            minlevel = 2,
            exclude = { "markdown", "help", "text", "rst" },
            exclude_nodetype = { "string", "comment" },
        })
    end,
}
