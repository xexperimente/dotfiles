local move = require('mini.move')

move.setup({
	mappings = {
		left = '<M-left>',
		right = '<M-right>',
		up = '<M-up>',
		down = '<M-down>',

		-- Move current line in Normal mode
		line_left = '<M-left>',
		line_right = '<M-right>',
		line_down = '<M-down>',
		line_up = '<M-up>',
	},
})
