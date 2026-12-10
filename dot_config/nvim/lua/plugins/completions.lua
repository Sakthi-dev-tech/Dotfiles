-- lazydev.nvim
require("lazydev").setup({
	library = { {
		path = "${3rd}/luv/library",
		words = { "vim%.uv" },
	} },
})

-- cmp-cmdline
local cmp = require("cmp")
cmp.setup.cmdline(":", {
	enabled = true,
	mapping = cmp.mapping.preset.cmdline(),
	sources = cmp.config.sources({
		{ name = "path" },
	}, {
		{ name = "cmdline" },
	}),
	matching = { disallow_symbol_nonprefix_matching = false },
})

-- nvim-cmp
local cmp = require("cmp")
require("luasnip.loaders.from_vscode").lazy_load()

-- Keep nvim-cmp for command-line completion only.
cmp.setup({ enabled = false })

-- blink.cmp
require("blink.cmp").setup({
	cmdline = {
		enabled = false,
	},
	completion = {
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 300,
			window = {
				border = "rounded",
				winhighlight = "Normal:CmpPmenu,FloatBorder:CmpBorder,EndOfBuffer:CmpPmenu",
			},
		},
		ghost_text = {
			enabled = true,
			show_with_menu = true,
		},
		list = {
			selection = {
				auto_insert = false,
				preselect = true,
			},
		},
		menu = {
			auto_show = true,
			border = "rounded",
			winhighlight = "Normal:CmpPmenu,FloatBorder:CmpBorder,CursorLine:PmenuSel,Search:None",
		},
	},
	fuzzy = {
		implementation = "lua",
	},
	keymap = {
		["<C-n>"] = { "select_next", "fallback" },
		["<C-p>"] = { "select_prev", "fallback" },
		["<C-y>"] = { "select_and_accept", "fallback" },
		["<CR>"] = { "accept", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },
		["<Tab>"] = false,
		preset = "default",
	},
	snippets = {
		preset = "luasnip",
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
		per_filetype = {
			lua = { "lazydev", "lsp", "path", "snippets", "buffer" },
		},
		providers = {
			lazydev = {
				module = "lazydev.integrations.blink",
				name = "LazyDev",
				score_offset = 100,
			},
		},
	},
})
