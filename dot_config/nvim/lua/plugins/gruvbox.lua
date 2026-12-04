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
