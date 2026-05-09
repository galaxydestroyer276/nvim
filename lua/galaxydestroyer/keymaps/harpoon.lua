return function()
    local harpoon = require("harpoon")

    local keys = {
        {
            "<A-a>",
            function()
                harpoon:list():add()
            end,
            desc = "Harpoon [A]dd File",
        },
        {
            "<A-e>",
            function()
                harpoon.ui:toggle_quick_menu(harpoon:list())
            end,
            desc = "Harpoon toggle Quick Menu",
        },
        {
            "<A-p>",
            function()
                harpoon:list():prev()
            end,
            desc = "Harpoon select [P]rev File",
        },
        {
            "<A-n>",
            function()
                harpoon:list():next()
            end,
            desc = "Harpoon select [N]ext File",
        },
    }

    for i = 1, 9 do
        table.insert(keys, {
            "<leader>" .. i,
            function()
                harpoon:list():select(i)
            end,
            desc = "Harpoon select File" .. "[" .. i .. "]",
        })
        table.insert(keys, {
            "<leader>r" .. i,
            function()
                local len = harpoon:list():length()
                harpoon:list():remove_at(len)
                for j = i + 1, len do
                    local item = harpoon:list():get(j)
                    harpoon:list():replace_at(j - 1, item)
                end
            end,
            desc = "Harpoon [R]elease File" .. "[" .. i .. "]",
        })
    end

    return keys
end
