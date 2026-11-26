local on_event = require('events').on_event

on_event('BufWritePre', {
	name = 'conform',
	opts = {
		notify_on_error = false,
		notify_no_formatters = false,
		formatters_by_ft = {
			-- cpp = { name = 'clangd', timeout_ms = 500, lsp_format = 'prefer' },
			cpp = { 'clang_format', lsp_format = 'prefer' },
			lua = { 'stylua' },
			rust = { name = 'rust_analyzer', timeout_ms = 500, lsp_format = 'prefer' },
			sh = { 'shfmt' },
			yaml = { 'oxfmt' },
			-- ['_'] = { 'trim_whitespace', 'trim_newlines' }, -- For filetypes without a formatter
		},
		format_on_save = {},
		formatters = {},
	},
	after = function()
		-- Use conform for gq.
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

		-- Start auto-formatting by default (and disable with my ToggleFormat command).
		vim.g.autoformat = true
	end,
})
