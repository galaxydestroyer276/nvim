vim.api.nvim_create_user_command("DropbarToggle", function()
    vim.g.dropbar_toggle = not vim.g.dropbar_toggle
end, {})
