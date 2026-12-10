-- alpha-nvim
local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

dashboard.section.header.val = {
	[[                                                                           ]],
	[[              ████ ██████           █████      ██                    ]],
	[[             ███████████             █████                           ]],
	[[             █████████ ███████████████████ ███   ███████████ ]],
	[[            █████████  ███    █████████████ █████ ██████████████ ]],
	[[           █████████ ██████████ █████████ █████ █████ ████ █████ ]],
	[[         ███████████ ███    ███ █████████ █████ █████ ████ █████]],
	[[        ██████  █████████████████████ ████ █████ █████ ████ ██████]],
}

dashboard.section.buttons.val = {
	dashboard.button("e", "  New file", "<cmd>ene<CR>"),
	dashboard.button("f", "  Find file", "<cmd>Telescope find_files<CR>"),
	dashboard.button("g", "󰱼  Find word", "<cmd>Telescope live_grep<CR>"),
	dashboard.button("r", "  Recent files", "<cmd>Telescope oldfiles<CR>"),
	dashboard.button("c", "  Config", "<cmd>e ~/.config/nvim/init.lua<CR>"),
	dashboard.button("l", "󰒲  Packages", "<cmd>packupdate<CR>"),
	dashboard.button("q", "󰅚  Quit", "<cmd>qa<CR>"),
}

alpha.setup(dashboard.config)
