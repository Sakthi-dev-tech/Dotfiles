return {
    "Mirsmog/real-icons.nvim",
    build = ":RealIcons install",
    config = function(_, opts)
        if vim.env.HC_TERMINAL_ID then
            -- shortcut: adapt the internal output hook until real-icons supports direct uploads.
            local kitty = require("real-icons.backend.kitty")
            local wrap = kitty.wrap_for_tmux
            kitty.wrap_for_tmux = function(data)
                local control, path = data:match("^\27_G([^;]+);(.-)\27\\$")
                if not control or not ("," .. control .. ","):find(",t=f,", 1, true) then
                    return wrap(data)
                end

                local file, err = io.open(vim.base64.decode(path), "rb")
                if not file then
                    vim.schedule(function() vim.notify("real-icons: " .. err, vim.log.levels.WARN) end)
                    return wrap(data)
                end
                local bytes, read_err = file:read("*a")
                file:close()
                if not bytes then
                    vim.schedule(function() vim.notify("real-icons: " .. read_err, vim.log.levels.WARN) end)
                    return wrap(data)
                end

                local payload = vim.base64.encode(bytes)
                local chunks = {}
                control = control:gsub("t=f", "t=d")
                for offset = 1, #payload, 4096 do
                    local more = offset + 4096 <= #payload and 1 or 0
                    local header = offset == 1 and control .. ",m=" .. more or "m=" .. more
                    chunks[#chunks + 1] = wrap("\27_G" .. header .. ";" .. payload:sub(offset, offset + 4095) .. "\27\\")
                end
                return table.concat(chunks)
            end
        end
        require("real-icons").setup(opts)
    end,
    opts = {
        backend = vim.env.TERM_PROGRAM == "rex" and "kitty" or "auto",
        integrations = {
            oil = true,
            lualine = true,
            bufferline = true,
            telescope = true,
        },
    },
}
