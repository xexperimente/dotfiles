-- nvim-treesitter/nvim-treesitter-textobjects
local setup_on_event = require('events').on_event

setup_on_event('BufReadPre', {
	name = 'nvim-treesitter-textobjects',
	after = function()
		local bind = vim.keymap.set
		local move = 'nvim-treesitter-textobjects.move'
		local swap = 'nvim-treesitter-textobjects.swap'

		-- swap
		bind('n', '<leader>a', function() require(swap).swap_next('@parameter.inner') end)
		bind('n', '<leader>A', function() require(swap).swap_previous('@parameter.inner') end)

		-- move
		bind('n', ']z', function() require(move).goto_next_start('@fold', 'folds') end)
		bind('n', '[z', function() require(move).goto_previous_start('@fold', 'folds') end)
		bind('n', ']a', function() require(move).goto_next_start('@parameter.inner', 'textobjects') end)
		bind('n', '[a', function() require(move).goto_previous_start('@parameter.inner', 'textobjects') end)
	end,
})
