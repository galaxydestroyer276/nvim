require("galaxydestroyer.keymaps.launchers")
require("galaxydestroyer.keymaps.diagnostics")

local map = function(lhs, rhs, desc, mode)
    mode = mode or "n"
    vim.keymap.set(mode, lhs, rhs, { desc = desc })
end

-- -- Disable arrow keys
-- map("<up>", "<Nop>","Disable arrow keys")
-- map("<down>", "<Nop>","Disable arrow keys")
-- map("<left>", "<Nop>","Disable arrow keys")
-- map("<right>", "<Nop>","Disable arrow keys")

-- Quick switch buffers
map("[b", "<Cmd>bprev<CR>", "Switch to previous buffer")
map("]b", "<Cmd>bnext<CR>", "Switch to next buffer")

map("gco", "o<esc>Vcx<esc><Cmd>normal gcc<CR>fxa<bs>")
map("gcO", "O<esc>Vcx<esc><Cmd>normal gcc<CR>fxa<bs>")

-- Better indenting in visual mode
map(">", ">gv", "indent and reselect visual selection", "v")
map("<", "<gv", "dedent and reselect visual selection", "v")
map("<Tab>", ">gv", "indent and reselect visual selection", "v")
map("<S-Tab>", "<gv", "dedent and reselect visual selection", "v")

-- Moving selection in visual mode
map("K", ":m '<-2<CR>gv=gv", "moving selection up in visual mode", "v")
map("J", ":m '>+1<CR>gv=gv", "moving selection down in visual mode", "v")

map("<leader><leader>", "<Cmd>nohlsearch<CR>", "Clear search highlights")
map("<leader>s", [[<Cmd>%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left><CR>]])
