return {
    "erl-koenig/theme-hub.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "rktjmp/lush.nvim",
    },
    lazy = false, -- Load on startup so the saved theme applies immediately
    priority = 1000, -- Load before other plugins
    opts = {
        persistent = true,
    },
    config = function(_, opts)
        require("theme-hub").setup(opts)
    end,
}
