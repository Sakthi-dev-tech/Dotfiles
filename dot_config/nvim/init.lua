local python_host = vim.fn.stdpath("data") .. "/molten-venv/bin/python"
if vim.fn.executable(python_host) == 1 then
	vim.g.python3_host_prog = python_host
end

require("vim-options")
require("plugins")
require("lsp")
