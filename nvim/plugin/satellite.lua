-- lewis6991/satellite.nvim
local on_enter = require('events').on_enter

on_enter({
	name = 'satellite',
	opts = {
		handlers = {
			cursor = { enable = true, symbols = { '▀', '▄' } },
			marks = { enable = false },
			gitsigns = { enable = false },
			minidiff = { enable = true },
			quickfix = { enable = false },
		},
	},
})
