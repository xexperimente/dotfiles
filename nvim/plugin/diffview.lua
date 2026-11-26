-- sindrets/diffview.nvim
require('events').on_enter({
	name = 'diffview',
	opts = {
		default_args = {
			DiffviewFileHistory = { '%' },
		},
	},
	after = function()
		local bind = vim.keymap.set

		bind('n', '<leader>df', '<cmd>DiffviewFileHistory<cr>', { desc = 'Open file history' })
		bind('n', '<leader>dv', '<cmd>DiffviewOpen<cr>', { desc = 'Open diffview' })
		bind('n', '<leader>dc', '<cmd>DiffviewClose<cr>', { desc = 'Close diffview' })
	end,
})
