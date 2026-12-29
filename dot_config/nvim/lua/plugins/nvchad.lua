return {
  "NvChad/ui",
  lazy = false,
  priority = 1000,
  dependencies = { "NvChad/base46", "nvzone/volt", "nvim-lua/plenary.nvim" },
  config = function()
    vim.g.base46_cache = vim.fn.stdpath("data") .. "/base46_cache/"
    vim.api.nvim_create_autocmd("User", {
      pattern = "NvThemeReload",
      callback = function()
        vim.api.nvim_exec_autocmds("ColorScheme", { pattern = require("nvconfig").base46.theme })
      end,
    })
    require("base46").load_all_highlights()
  end,
  keys = {
    { "<leader>th", function() require("nvchad.themes").open() end, desc = "Switch theme" },
  },
}
