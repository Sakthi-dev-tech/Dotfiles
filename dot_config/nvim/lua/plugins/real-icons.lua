return {
    "Mirsmog/real-icons.nvim",
    build = ":RealIcons install",
    opts = {
        backend = vim.env.HC_TERMINAL_ID and "disabled" or "auto",
        integrations = {
            oil = true,
            lualine = true,
            bufferline = true,
            telescope = true,
        },
    },
}
