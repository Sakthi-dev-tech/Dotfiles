local max_image_size = 45

return {
    "3rd/image.nvim",
    build = false, -- Use the ImageMagick CLI instead of building the Lua rock.
    config = function(_, opts)
        local image = require("image")

        if vim.env.HC_TERMINAL_ID then
            -- shortcut: patch the internal Kitty writer until Herdr file transfers work.
            local kitty = require("image/backends/kitty/helpers")
            local write_graphics = kitty.write_graphics
            kitty.write_graphics = function(config, data, chunk_size)
                if data and config.transmit_medium == "f" then
                    config = vim.tbl_extend("force", {}, config, { transmit_medium = "d" })
                end
                return write_graphics(config, data, chunk_size)
            end
        end

        local function below_reference(options)
            if options and options.namespace and options.with_virtual_padding then
                options = vim.tbl_extend("force", {}, options, { render_offset_top = 1 })
            end
            return options
        end

        -- Document integrations otherwise draw on the reference's own row.
        local from_file = image.from_file
        image.from_file = function(path, options)
            return from_file(path, below_reference(options))
        end

        image.setup(opts)
    end,
    opts = {
        max_width = max_image_size,
        max_height = max_image_size,
        scale_factor = 1.5,
        max_height_window_percentage = math.huge,
        max_width_window_percentage = math.huge,
        window_overlap_clear_enabled = true,
        editor_only_render_when_focused = true,
        tmux_show_only_in_active_window = true,
    },
}
