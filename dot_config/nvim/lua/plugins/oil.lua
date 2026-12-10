-- Plugin configuration; packages are declared in plugins/packages.lua.

require("oil").setup({
	win_options = {
		signcolumn = "yes:2",
	},
	keymaps = {
		["<BS>"] = { "actions.parent", mode = "n" },
		["."] = { "actions.toggle_hidden", mode = "n" },
		["<CR>"] = { "actions.select" },
	},
})
require("oil-lsp-diagnostics").setup()
require("oil-git-status").setup({})

vim.keymap.set("n", "<leader>e", "<CMD>Oil --float<CR>", { desc = "Open parent directory" })
