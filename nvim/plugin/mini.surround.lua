-- mini-nvim/mini.surround
require('events').on_enter({
	name = 'mini.surround',
	opts = {
		mappings = {
			add = 'gsa', -- Add surrounding in Normal and Visual modes
			delete = 'gsd', -- Delete surrounding
			find = 'gsf', -- Find surrounding (to the right)
			find_left = 'gsF', -- Find surrounding (to the left)
			highlight = 'gsh', -- Highlight surrounding
			replace = 'gsr', -- Replace surrounding
			update_n_lines = nil, -- 'gsn'
		},
	},
})
