local specs = require("plugins.packages")

-- vim.pack installs packages; these hooks replace lazy.nvim build actions.
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(event)
		if event.data.kind ~= "install" and event.data.kind ~= "update" then
			return
		end
		local name, path = event.data.spec.name, event.data.path
		if name == "telescope-fzf-native.nvim" then
			vim.system({ "make" }, { cwd = path }, function(result)
				if result.code ~= 0 then
					vim.schedule(function()
						vim.notify("telescope-fzf-native build failed: " .. (result.stderr or ""), vim.log.levels.ERROR)
					end)
				end
			end)
		elseif name == "LuaSnip" then
			vim.system({ "make", "install_jsregexp" }, { cwd = path }, function(result)
				if result.code ~= 0 then
					vim.schedule(function()
						vim.notify("LuaSnip build failed: " .. (result.stderr or ""), vim.log.levels.ERROR)
					end)
				end
			end)
		elseif name == "molten-nvim" then
			vim.schedule(function()
				vim.cmd.UpdateRemotePlugins()
			end)
		elseif name == "real-icons.nvim" then
			vim.schedule(function()
				vim.cmd("RealIcons install")
			end)
		elseif name == "nvim-treesitter" then
			vim.schedule(function()
				vim.cmd.TSUpdate()
			end)
		end
	end,
})

vim.pack.add(specs, { confirm = false })

local modules = {
	"gruvbox",
	"notify",
	"snacks",
	"completions",
	"blink-indent",
	"autoclose",
	"better-highlights",
	"bufferline",
	"dashboard",
	"flash",
	"git-integrations",
	"highlight-colours",
	"hlslens",
	"image",
	"jupyter-notebook",
	"lazy-git",
	"leetcode",
	"lualine",
	"markdown",
	"marks",
	"mini-ai",
	"mini-surround",
	"noice",
	"oil",
	"opencode",
	"quickfix",
	"real-icons",
	"telescope",
	"treesitter",
	"treesj",
	"ts-autotag",
	"typst",
	"which-key",
}
for _, module in ipairs(modules) do
	require("plugins." .. module)
end
