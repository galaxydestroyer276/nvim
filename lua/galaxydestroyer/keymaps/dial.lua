return {
    {
        "<C-a>",
        function()
            require("dial.map").manipulate("increment", "normal")
        end,
        desc = "dial increment normal",
    },
    {
        "<C-x>",
        function()
            require("dial.map").manipulate("decrement", "normal")
        end,
        desc = "dial decrement normal",
    },
    {
        "g<C-a>",
        function()
            require("dial.map").manipulate("increment", "gnormal")
        end,
        desc = "dial increment gnormal",
    },
    {
        "g<C-x>",
        function()
            require("dial.map").manipulate("decrement", "gnormal")
        end,
        desc = "dial decrement gnormal",
    },
    {
        "<C-a>",
        function()
            require("dial.map").manipulate("increment", "visual")
        end,
        mode = "x",
        desc = "dial increment visual",
    },
    {
        "<C-x>",
        function()
            require("dial.map").manipulate("decrement", "visual")
        end,
        mode = "x",
        desc = "dial decrement visual",
    },
    {
        "g<C-a>",
        function()
            require("dial.map").manipulate("increment", "gvisual")
        end,
        mode = "x",
        desc = "dial increment gvisual",
    },
    {
        "g<C-x>",
        function()
            require("dial.map").manipulate("decrement", "gvisual")
        end,
        mode = "x",
        desc = "dial decrement gvisual",
    },
}
