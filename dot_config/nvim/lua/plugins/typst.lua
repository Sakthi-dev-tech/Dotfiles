return {
  "niuiic/typst-preview.nvim",
  ft = "typst",
  dependencies = {
    "niuiic/core.nvim",
  },
  opts = {
    -- Leave empty to use defaults, or override options here:
    -- clean_temp_pdf = true,
  },
  keys = {
    {
      "<leader>tp",
      function()
        require("typst-preview").preview()
      end,
      ft = "typst",
      desc = "Preview Typst document",
    },
  },
}
