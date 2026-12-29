return {
    -- lazy.nvim
    {
        "folke/snacks.nvim",
        ---@type snacks.Config
        opts = {
            scroll = {
                -- your scroll configuration comes here
                enabled = true,
                animate = {
                    duration = { step = 10, total = 200 },
                    easing = "linear",
                },
            },

            terminal = {
                -- terminal configuration
                win = {
                    style = "terminal",
                    position = "bottom",
                    height = 0.4,
                },
            },

            image = {
                enabled = true,
                formats = {},
                doc = { enabled = false },
                math = { enabled = false },
            },
        },
        config = function(_, opts)
            require("snacks").setup(opts)

            -- Leave ordinary images and Molten output to image.nvim.
            local doc = Snacks.image.doc
            local find = doc.find
            doc.find = function(buf, callback, range)
                find(buf, function(images)
                    callback(vim.tbl_filter(function(img)
                        return img.lang == "mermaid" and vim.fn.mode() == "n"
                    end, images))
                end, range)
            end
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "markdown",
                callback = function(ev)
                    Snacks.image.terminal.detect(function()
                        if not vim.api.nvim_buf_is_valid(ev.buf) or vim.b[ev.buf].snacks_image_attached then
                            return
                        end
                        if not Snacks.image.terminal.env().placeholders then return end
                        vim.b[ev.buf].snacks_image_attached = true
                        local inline = Snacks.image.inline.new(ev.buf)
                        vim.api.nvim_create_autocmd("ModeChanged", {
                            buffer = ev.buf,
                            group = "snacks.image.inline." .. ev.buf,
                            callback = function() inline:update() end,
                        })
                    end)
                end,
            })
        end,

        keys = {
            {
                "<leader>T",
                function()
                    Snacks.terminal.toggle()
                end,
                mode = { "n", "t" },
                desc = "Toggle Snacks Terminal",
            },
        },
    },
}
