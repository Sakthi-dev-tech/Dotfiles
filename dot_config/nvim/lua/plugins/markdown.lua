-- obsidian.nvim
require("obsidian").setup({
	attachments = {
		folder = "Attachments",
	},
	legacy_commands = false,
	picker = {
		name = "telescope.nvim",
	},
	templates = {
		folder = "999 Templates",
	},
	ui = {
		enable = false,
	},
	workspaces = { {
		name = "Obsidian Vault",
		path = "/home/sakthi/Documents/Obsidian Vault",
	} },
})
vim.keymap.set("n", "<leader>p", "<cmd>Obsidian paste_img<cr>", {
	desc = "Paste image from system clipboard",
})

-- render-markdown.nvim
require("render-markdown").setup({
	anti_conceal = {
		ignore = {
			latex = true,
		},
	},
	latex = {
		block = true,
		enabled = true,
		inline = true,
	},
})
