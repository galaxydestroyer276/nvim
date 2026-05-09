return function(event)
    local map = function(lhs, func, desc, mode)
        mode = mode or "n"
        vim.keymap.set(mode, lhs, func, {
            buffer = event.buf,
            desc = "LSP: " .. desc,
        })
    end
    map("K", vim.lsp.buf.hover, "Hover over symbol")
    map("grd", vim.lsp.buf.definition, "[G]oto [D]efinition")
    map("grD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
    map("grt", vim.lsp.buf.type_definition, "[G]oto [T]ype definition")
    map("grr", vim.lsp.buf.references, "[G]oto [R]eferences")
    map("gri", vim.lsp.buf.implementation, "[G]oto [I]implementation")
    map("grn", vim.lsp.buf.rename, "[R]e[n]ame symbol")
    map("gra", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })
    map("grf", vim.lsp.buf.format, "[C]ode [F]ormat")
    map(
        "<C-s>",
        vim.lsp.buf.signature_help,
        "show function [S]ignature",
        { "i" }
    )
end
