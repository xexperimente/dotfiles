-- mini-nvim/mini.diff
require('events').on_enter({
	name = 'mini.diff',
	opts = {
		view = {
			style = 'sign',
			signs = { add = '┃', change = '┃', delete = '┃' },
		},
	},
	after = function(mod)
		local bind = vim.keymap.set

		bind('n', '<leader>gc', '<cmd>lua MiniDiff.toggle_overlay()<cr>', { desc = 'Show diff overlay' })
	end,
})
