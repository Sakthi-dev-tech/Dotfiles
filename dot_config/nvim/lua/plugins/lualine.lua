return {
    "nvim-lualine/lualine.nvim",
    opts = {
        options = {
            theme = "auto",
            globalstatus = true,
            component_separators = "",
            section_separators = { left = "", right = "" },
        },
        sections = {
            lualine_a = { { "mode", icon = "" } },
            lualine_b = {
                { "filetype", icon_only = true, padding = { left = 1, right = 0 } },
                "filename",
            },
            lualine_c = { "branch", "diff" },
            lualine_x = {
                { "diagnostics", sources = { "nvim_workspace_diagnostic" } },
                { "lsp_status", icon = "" },
            },
            lualine_y = {
                {
                    function()
                        return vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
                    end,
                    icon = "󰉋",
                    cond = function()
                        return vim.o.columns > 85
                    end,
                },
            },
            lualine_z = { { "%l/%v", icon = "" } },
        },
    },
}
