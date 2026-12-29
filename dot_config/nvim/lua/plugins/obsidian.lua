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
                { path = vim.fs.root(0, ".obsidian") or vim.fn.expand("~/Documents/Obsidian Vault") },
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
        config = function(_, opts)
            require("obsidian").setup(opts)
            local Workspace = require("obsidian.workspace")
            vim.api.nvim_create_autocmd("User", {
                pattern = "ObsidianNoteEnter",
                callback = function()
                    vim.keymap.set("n", "<leader>os", "<cmd>Obsidian search<cr>", { buffer = true, desc = "Search Obsidian notes" })
                    vim.keymap.set("n", "<leader>ot", "<cmd>Obsidian template<cr>", { buffer = true, desc = "Insert Obsidian template" })
                end,
            })
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "markdown",
                callback = function(ev)
                    local root = vim.fs.root(ev.buf, ".obsidian")
                    if root and not Workspace.find(root, Obsidian.workspaces) then
                        table.insert(Obsidian.workspaces, Workspace.new({ path = root }))
                    end
                end,
            })
        end,
        keys = {
            { "<leader>p", "<cmd>Obsidian paste_img<cr>", desc = "Paste image from system clipboard" },
        },
    },
    {
        "MeanderingProgrammer/render-markdown.nvim",
        dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
        ft = "markdown",
        cmd = "RenderMarkdown",
        keys = {
            { "<leader>om", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle Markdown rendering" },
        },
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {
            preset = "obsidian",
            render_modes = { "n", "c", "t" },
            restart_highlighter = false,
            anti_conceal = { enabled = false },
            latex = {
                enabled = true,
                inline = true,
                block = true,
            },
        },
    },
}
