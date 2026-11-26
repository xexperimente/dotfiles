-- r4ppz/lspeek.nvim
local on_enter = require('events').on_enter

on_enter({
	name = 'lspeek',
	opts = {
		window = {
			width = 70,
			height = 15,
			border = 'single',
		},
		stack_limit = 7,
		select_first = false,
		keymaps = {
			close = 'q',
			split = 's',
			vsplit = 'v',
			enter = '<CR>',
		},
	},
	after = function(mod)
		local bind = vim.keymap.set

		bind('n', '<a-f12>', mod.peek_definition, { desc = 'Peek definition' })
		bind('n', '<c-f12>', mod.peek_type_definition, { desc = 'Peek type definition' })
	end,
})
