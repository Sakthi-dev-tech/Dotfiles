return {
    {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        cmd = { "TodoTelescope", "TodoQuickFix", "TodoLocList" },
        keys = {
            { "<leader>st", "<cmd>TodoTelescope<cr>", desc = "Search Todos" },
        },
        opts = {},
    },
    {
        "nvim-telescope/telescope.nvim",
        version = "*",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
            "nvim-telescope/telescope-ui-select.nvim",
        },
        config = function()
            local telescope = require("telescope")
            local builtin = require("telescope.builtin")
            local actions = require("telescope.actions")

            telescope.setup({
                defaults = {
                    prompt_prefix = "   ",
                    selection_caret = " ",
                    entry_prefix = " ",
                    sorting_strategy = "ascending",
                    layout_config = {
                        width = 0.87,
                        height = 0.80,
                        horizontal = { prompt_position = "top", preview_width = 0.55 },
                    },
                    mappings = {
                        n = {
                            ["l"] = actions.select_default,
                            ["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist
                        },
                        i = {
                            ["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist
                        },
                    },
                },
                extensions = {
                    fzf = {
                        case_mode = "ignore_case",
                    },
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown({}),
                    },
                },
            })

            telescope.load_extension("fzf")
            telescope.load_extension("ui-select")

            vim.keymap.set("n", "<leader><space>", builtin.find_files, { desc = "Find files" })
            vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "Workspace diagnostics" })
            vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "Live grep" })
            vim.keymap.set("n", "<leader>gC", builtin.git_commits, { desc = "Git commits" })
        end,
    },
}
