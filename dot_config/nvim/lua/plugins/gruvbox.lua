-- gruvbox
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
