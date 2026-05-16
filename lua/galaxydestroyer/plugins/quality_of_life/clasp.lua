return {
    url = "https://github.com/xzbdmw/clasp.nvim",
    keys = {
        {
            "<c-l>",
            function()
                require("clasp").wrap("next")
            end,
            mode = { "n", "i" },
        },
        {
            "<c-;>",
            function()
                require("clasp").wrap("prev")
            end,
            mode = { "n", "i" },
        },
    },
    config = function()
        require("clasp").setup({
            pairs = {
                ["{"] = "}",
                ["\""] = "\"",
                ["'"] = "'",
                ["("] = ")",
                ["["] = "]",
                ["<"] = ">",
            },
            keep_insert_mode = true,
            remove_pattern = nil,
            -- remove_pattern = "[a-zA-Z_%-]+$",
            -- a more aggressive approach if you run into problems.
        })

        -- vim.keymap.set({ "n", "i" }, "<c-l>", function()
        -- 	require("clasp").wrap("next")
        -- end)

        -- vim.keymap.set({ "n", "i" }, "<c-a>", function()
        -- 	require("clasp").wrap("prev")
        -- end)

        -- If you want to exclude nodes whose end row is not current row
        -- vim.keymap.set({ "n", "i" }, "<c-l>", function()
        -- 	require("clasp").wrap("next", function(nodes)
        -- 		local n = {}
        -- 		for _, node in ipairs(nodes) do
        -- 			if node.end_row == vim.api.nvim_win_get_cursor(0)[1] - 1 then
        -- 				table.insert(n, node)
        -- 			end
        -- 		end
        -- 		return n
        -- 	end)
        -- end)
    end,
}
