local map = function(lhs, func)
    vim.keymap.set("n", lhs, func)
end

local function diagnostic_jump(next, severity)
    return vim.diagnostic.jump({
        count = next and 1 or -1,
        severity = severity and vim.diagnostic.severity[severity] or nil,
        float = true,
    })
end

-- diagnostic-severity: "ERROR" | "WARN" | "INFO" | "HINT"
map("[d", function()
    diagnostic_jump(false)
end)
map("]d", function()
    diagnostic_jump(true)
end)
map("[e", function()
    diagnostic_jump(false, "ERROR")
end)
map("]e", function()
    diagnostic_jump(true, "ERROR")
end)
map("[w", function()
    diagnostic_jump(false, "WARN")
end)
map("]w", function()
    diagnostic_jump(true, "WARN")
end)
map("[i", function()
    diagnostic_jump(false, "INFO")
end)
map("]i", function()
    diagnostic_jump(true, "INFO")
end)
map("[h", function()
    diagnostic_jump(false, "HINT")
end)
map("]h", function()
    diagnostic_jump(true, "HINT")
end)
map("<leader>gv", vim.diagnostic.open_float)
map("<leader>gl", vim.diagnostic.setloclist)
