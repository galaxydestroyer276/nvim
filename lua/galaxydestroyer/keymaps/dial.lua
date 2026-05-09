return function()
    local dial = require("dial.map")
    return {
        {
            "<C-a>",
            function()
                dial.manipulate("increment", "normal")
            end,
            desc = "",
        },
        {
            "<C-x>",
            function()
                dial.manipulate("decrement", "normal")
            end,
            desc = "",
        },
        {
            "g<C-a>",
            function()
                dial.manipulate("increment", "gnormal")
            end,
            desc = "",
        },
        {
            "g<C-x>",
            function()
                dial.manipulate("decrement", "gnormal")
            end,
            desc = "",
        },
        {
            "<C-a>",
            function()
                dial.manipulate("increment", "visual")
            end,
            desc = "",
        },
        {
            "<C-x>",
            function()
                dial.manipulate("decrement", "visual")
            end,
            desc = "",
        },
        {
            "g<C-a>",
            function()
                dial.manipulate("increment", "gvisual")
            end,
            desc = "",
        },
        {
            "g<C-x>",
            function()
                dial.manipulate("decrement", "gvisual")
            end,
            desc = "",
        },
    }
end
