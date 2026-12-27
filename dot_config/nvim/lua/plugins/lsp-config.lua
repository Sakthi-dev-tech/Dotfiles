-- Some servers only diagnose loaded files. Keep background buffers out of the buffer list.
local scanned = {}
local function load_project(root, force)
    if not root or root == "/" or root == vim.uv.os_homedir() then return end
    if scanned[root] and force == nil then return end
    scanned[root] = true
    local cmd = { "rg", "--files", "--null", "--max-filesize", "512K", "-g", "!node_modules", "-g", "!vendor" }
    vim.system(cmd, { cwd = root }, vim.schedule_wrap(function(result)
        if result.code > 1 then
            scanned[root] = nil
            vim.notify(result.stderr, vim.log.levels.WARN)
            return
        end
        local supported = {}
        for _, config in ipairs(vim.lsp.get_configs({ enabled = true })) do
            for _, ft in ipairs(config.filetypes or {}) do supported[ft] = true end
        end
        local paths = {}
        for file in result.stdout:gmatch("[^%z]+") do
            local path = vim.fs.joinpath(root, file)
            if supported[vim.filetype.match({ filename = path })] then
                paths[#paths + 1] = path
                if not force and #paths > 50 then
                    vim.notify("Over 50 source files: use :ProjectDiagnostics! to load them all")
                    return
                end
            end
        end
        for _, path in ipairs(paths) do
            if vim.fn.filereadable(path) == 1 then
                local buf = vim.fn.bufadd(path)
                if buf > 0 and not vim.api.nvim_buf_is_loaded(buf) then
                    local guard = vim.api.nvim_create_autocmd("SwapExists", {
                        buffer = buf,
                        callback = function() vim.v.swapchoice = "q" end,
                    })
                    local ok, err = pcall(vim.fn.bufload, buf)
                    vim.api.nvim_del_autocmd(guard)
                    if not ok then vim.notify("Skipped " .. path .. ": " .. err, vim.log.levels.WARN) end
                end
            end
        end
    end))
end

return {
    {
        "mason-org/mason.nvim",
        opts = {},
    },

    {
        "neovim/nvim-lspconfig",
        dependencies = { "saghen/blink.cmp" },
        config = function()
            local capabilities = require("blink.cmp").get_lsp_capabilities()
            local servers = {
                "html",
                "cssls",
                "pyright",
                "tsc",
                "jdtls",
                "clangd",
                "qmlls",
                "lua_ls",
                "zls"
            }

            for _, server in ipairs(servers) do
                vim.lsp.config(server, { capabilities = capabilities })
            end

            vim.lsp.config("pyright", {
                before_init = function(params)
                    -- Let Pyright push unopened-file diagnostics without a manual workspace request.
                    params.capabilities.textDocument.diagnostic = nil
                end,
                settings = { python = { analysis = { diagnosticMode = "workspace" } } },
            })

            vim.lsp.config("qmlls", {
                cmd = { "qmlls6" }, -- Change to 'qmlls6' if using a specific Qt6 binary
                filetypes = { "qml", "qmljs" },
                root_markers = { ".git", "qmldir" },
                single_file_support = true,
            })

            vim.lsp.enable(servers)

            vim.diagnostic.config({
                virtual_text = true,
                signs = false,
                underline = true,
                update_in_insert = false,
                severity_sort = true,
                float = {
                    border = "rounded",
                },
            })

            vim.api.nvim_create_user_command("ProjectDiagnostics", function(opts)
                local client = vim.lsp.get_clients({ bufnr = 0 })[1]
                load_project(vim.fs.root(0, ".git") or (client and client.root_dir) or vim.fn.getcwd(), opts.bang)
            end, { bang = true })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(event)
                    local client = vim.lsp.get_client_by_id(event.data.client_id)
                    load_project(vim.fs.root(event.buf, ".git") or (client and client.root_dir))

                    if client and client:supports_method("textDocument/inlayHint") then
                        vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
                    end

                    vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
                    vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Show line diagnostics" })
                    vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Actions" })

                    vim.keymap.set("n", "[d", function()
                        vim.diagnostic.jump({ count = -1, float = true })
                    end, { desc = "Previous diagnostic" })

                    vim.keymap.set("n", "]d", function()
                        vim.diagnostic.jump({ count = 1, float = true })
                    end, { desc = "Next diagnostic" })

                    vim.keymap.set("n", "]e", function()
                        vim.diagnostic.jump({
                            count = 1,
                            float = true,
                            severity = vim.diagnostic.severity.ERROR,
                        })
                    end, { desc = "Next error" })

                    vim.keymap.set("n", "[e", function()
                        vim.diagnostic.jump({
                            count = -1,
                            float = true,
                            severity = vim.diagnostic.severity.ERROR,
                        })
                    end, { desc = "Previous error" })

                    vim.keymap.set("n", "]w", function()
                        vim.diagnostic.jump({
                            count = 1,
                            float = true,
                            severity = vim.diagnostic.severity.WARN,
                        })
                    end, { desc = "Next warning" })

                    vim.keymap.set("n", "[w", function()
                        vim.diagnostic.jump({
                            count = -1,
                            float = true,
                            severity = vim.diagnostic.severity.WARN,
                        })
                    end, { desc = "Previous warning" })
                    vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics list" })
                end,
            })
        end,
    },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        opts = {
            ensure_installed = {
                "html",
                "cssls",
                "pyright",
                "tsc",
                "jdtls",
                "clangd",
                "qmlls",
                "lua_ls",
                "zls"
            },
            automatic_install = true,
            automatic_enable = true,
        },
    },
}
