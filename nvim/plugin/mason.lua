-- williamboman/mason.nvim
require('events').on_enter({
	name = 'mason',
	opts = {
		ui = {
			border = vim.g.winborder,
			icons = require('icons').mason,
		},
	},
	after = function()
		local bind = vim.keymap.set

		bind('n', '<leader>pm', '<cmd>Mason<cr>', { desc = 'Show mason' })
		bind('n', '<leader>pM', '<cmd>MasonUpdate<cr>', { desc = 'Update mason' })
	end,
})
