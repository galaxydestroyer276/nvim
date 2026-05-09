return function()
    local telescope = require("telescope.builtin")

    return {
        {
            "<leader>ff",
            telescope.find_files,
            desc = "[F]ind [F]iles",
        },
        {
            "<leader>fg",
            telescope.live_grep,
            desc = "[F]ind by [G]rep",
        },
        {
            "<leader>fw",
            telescope.grep_string,
            desc = "[F]ind current [W]ord",
        },
        {
            "<leader>gf",
            telescope.git_files,
            desc = "find [G]it [F]iles",
        },
        {
            "<leader>fb",
            telescope.buffers,
            desc = "[F]ind [B]uffers",
        },
        {
            "<leader>ds",
            telescope.lsp_document_symbols,
            desc = "find [D]ocument [S]ymbols",
        },
        {
            "<leader>fc",
            telescope.commands,
            desc = "[F]ind [C]ommands",
        },
        {
            "<leader>fh",
            telescope.help_tags,
            desc = "[F]ind [H]elp tags",
        },
        {
            "<leader>key",
            telescope.keymaps,
            desc = "find [KEY]maps",
        },
    }
end
