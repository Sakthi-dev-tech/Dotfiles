-- which-key.nvim
local opts = {
	icons = {
		breadcrumb = "»",
		ellipsis = "...",
		group = "+",
		separator = "➜",
	},
	notify = true,
	preset = "helix",
	show_keys = true,
}
local wk = require("which-key")
wk.setup(opts)

wk.add({
	{ "<leader>g", group = "Goto" },
	{ "<leader>s", group = "Telescope" },
	{ "<leader>c", group = "Code" },
	{ "<leader>f", group = "Format" },
	{ "<leader>b", group = "Buffer" },
	{ "<leader>d", group = "Debugger" },
	{ "<leader>j", group = "Jupyter Notebook" },
	{ "<leader>m", desc = "Toggle oneline/multiline" },
})
vim.keymap.set("n", "<leader>?", function()
	require("which-key").show({ global = false })
end, {
	desc = "Buffer Local Keymaps (which-key)",
})
