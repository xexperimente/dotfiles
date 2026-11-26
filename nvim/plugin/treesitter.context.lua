-- nvim-treesitter/nvim-treesitter-context
require('events').on_enter({
	name = 'treesitter-context',
	opts = {
		-- Avoid the sticky context from growing a lot.
		max_lines = 3,
		-- Match the context lines to the source code.
		multiline_threshold = 1,
		-- Disable it when the window is too small.
		min_window_height = 20,
		-- Nicer separator
		separator = '',
	},
	after = function()
		local bind = vim.keymap.set

		bind('n', '<leader>uc', '<cmd>TSContext toggle<cr>', { desc = 'Toggle treesitter context' })
	end,
})
