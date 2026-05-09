local map = function(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { desc = "CMD: " .. desc })
end

map("<leader>pv", vim.cmd.Ex, "default file explorer")
map("<leader>cl", vim.cmd.Lazy, "run [C]ommand [L]azy")
map("<leader>cm", vim.cmd.Mason, "run [C]ommand [M]ason")
map("-", vim.cmd.Oil, "Oil file explorer")
map("<leader>ft", function()
    vim.cmd.Neotree("right")
end, "show [F]ile [T]ree")
map("<leader>td", vim.cmd.DropbarToggle, "[T]oggle [D]ropbar")
map("<leader>u", vim.cmd.UndotreeToggle, "toggle [U]ndo tree")
map("<leader>ti", vim.cmd.IndentToggle, "[T]oggle [I]ndent guides")
