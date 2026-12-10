-- snacks.nvim
require("snacks").setup({
	image = {
		enabled = false,
	},
	scroll = {
		animate = {
			duration = {
				step = 10,
				total = 200,
			},
			easing = "linear",
		},
		enabled = true,
	},
	terminal = {
		win = {
			height = 0.4,
			position = "bottom",
			style = "terminal",
		},
	},
})
vim.keymap.set({ "n", "t" }, "<leader>T", function()
	Snacks.terminal.toggle()
end, {
	desc = "Toggle Snacks Terminal",
})
