-- todo-comments.nvim
require("todo-comments").setup({})
vim.keymap.set("n", "<leader>st", "<cmd>TodoTelescope<cr>", {
	desc = "Search Todos",
})

-- telescope.nvim
local telescope = require("telescope")
local builtin = require("telescope.builtin")
local actions = require("telescope.actions")

telescope.setup({
	defaults = {
		mappings = {
			n = {
				["l"] = actions.select_default,
				["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist,
			},
			i = {
				["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist,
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
vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>gC", builtin.git_commits, { desc = "Git commits" })
