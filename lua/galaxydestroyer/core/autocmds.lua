local function augroup(name)
    return vim.api.nvim_create_augroup(
        "galaxydestroyer_" .. name,
        { clear = true }
    )
end

vim.api.nvim_create_autocmd("LspAttach", {
    group = augroup("lsp_attach"),
    callback = function(event)
        require("galaxydestroyer.keymaps.lspattach")(event)
        vim.api.nvim_create_autocmd("BufWritePre", {
            group = augroup("format_on_save"),
            buffer = event.buf,
            callback = function(args)
                vim.lsp.buf.format({
                    sync = false,
                    bufnr = args.buf,
                })
            end,
        })
    end,
})

-- vim.api.nvim_create_autocmd("BufWritePre", {
--     group = augroup("format"),
--     pattern = "*",
--     callback = function(args)
--         require("conform").format({ bufnr = args.buf })
--     end,
-- })

vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup("highlight_yank"),
    callback = function()
        (vim.hl or vim.highlight).on_yank()
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    group = augroup("close_with_q"),
    pattern = {
        "help",
        "checkhealth",
        "qf",
    },
    callback = function(event)
        vim.bo[event.buf].buflisted = false
        vim.schedule(function()
            vim.keymap.set("n", "q", function()
                vim.cmd("close")
                pcall(vim.api.nvim_buf_delete, event.buf, { force = true })
            end, { buffer = event.buf })
        end)
    end,
})
