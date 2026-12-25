return {
    {
        "obsidian-nvim/obsidian.nvim",
        lazy = false,
        version = "*", -- use latest release, remove to use latest commit
        ---@module 'obsidian'
        ---@type obsidian.config
        opts = {
            legacy_commands = false,
            ui = { enable = false },
            workspaces = {
                {
                    name = "Obsidian Vault",
                    path = "/home/sakthi/Documents/Obsidian Vault",
                },
                {
                    name = "Obsidian Vault",
                    path = "/Users/sakthi/Documents/Obsidian Vault"
                }
            },
            templates = {
                folder = "999 Templates",
            },
            attachments = {
                folder = "Attachments",
            },
            picker = {
                name = "telescope.nvim",
            },
        },
        keys = {
            { "<leader>p", "<cmd>Obsidian paste_img<cr>", desc = "Paste image from system clipboard" },
        },
    },
    {
        "MeanderingProgrammer/render-markdown.nvim",
        dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" }, -- if you use the mini.nvim suite
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {
            anti_conceal = {
                ignore = { latex = true },
            },
            latex = {
                enabled = true,
                inline = true,
                block = true,
            },
        },
    },
}
