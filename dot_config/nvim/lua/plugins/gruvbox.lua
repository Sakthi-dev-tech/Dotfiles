return {
    "https://gitlab.com/motaz-shokry/gruvbox.nvim",
    name = "gruvbox",
    priority = 1000,
    dependencies = {
        { "nvim-mini/mini.icons", opts = {} },
        { "nvim-tree/nvim-web-devicons", opts = {} },
    },
    config = function()
        require("gruvbox").setup({
            variant = "hard",
            dark_variant = "hard",

            highlight_groups = {
                TelescopeNormal = { fg = "fg", bg = "bg_second" },
                TelescopeBorder = { fg = "bg4", bg = "bg_second" },
                TelescopeResultsTitle = { fg = "fg", bg = "bg_second", bold = true },
                TelescopePromptNormal = { fg = "fg", bg = "bg_third" },
                -- Match Gruvbox's spelling so its border definition is replaced.
                TelescopePromptborder = { fg = "bg4", bg = "bg_third" },
                TelescopePromptPrefix = { fg = "red_lite", bg = "bg_third" },
                TelescopePromptTitle = { fg = "bg_main", bg = "red_lite", bold = true },
                TelescopePreviewTitle = { fg = "bg_main", bg = "green_lite", bold = true },
                TelescopeMatching = { fg = "blue_lite", bold = true },
            },

            enable = {
                terminal = true,
                migrations = true, -- Handle deprecated options automatically
                devicons = true, -- Theming devicons with gruvbox
                lualine = true,
            },
        })

        vim.cmd("colorscheme gruvbox-hard")
    end,
}
