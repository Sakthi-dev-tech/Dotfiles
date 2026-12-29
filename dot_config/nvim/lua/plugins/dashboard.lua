return {
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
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
        dashboard.button("l", "󰒲  Lazy", "<cmd>Lazy<CR>"),
        dashboard.button("q", "󰅚  Quit", "<cmd>qa<CR>"),
      }

      dashboard.section.header.opts.hl = "AlphaHeader"
      for _, button in ipairs(dashboard.section.buttons.val) do
        button.opts.hl = "AlphaButtons"
      end
      alpha.setup(dashboard.config)
    end,
  },
}
