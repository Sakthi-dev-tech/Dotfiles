-- typst-preview.nvim
require("typst-preview").setup({})
vim.keymap.set("n", "<leader>tp", function()
	require("typst-preview").preview()
end, {
	desc = "Preview Typst document",
})
