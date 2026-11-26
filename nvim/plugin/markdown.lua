-- meanderingprogrammer/render-markdown.nvim
require('events').on_event('FileType', {
	name = 'render-markdown',
	pattern = 'markdown',
	opts = {
		render_modes = { 'n', 'c', 't' },
		anti_conceal = { enabled = false },
		html = { enabled = false },
		latex = { enabled = false },
		code = {
			sign = false,
			border = 'thin',
			width = 'block',
			inline_pad = 1,
			left_pad = 2,
			right_pad = 2,
			language_icon = false,
			language_name = false,
			language_left = '█',
			language_right = '█',
			language_border = '▄', -- ▃
		},
		heading = {
			sign = false,
			width = 'block',
			right_pad = 1,
			position = 'inline',
			icons = require('icons').heading,
			backgrounds = { 'FloatTitle' },
			foregrounds = { 'FloatTitle' },
		},
		link = {
			footnote = { enabled = true, icon = '' },
		},
		bullet = {
			left_pad = 1,
			icons = { '', '', '' },
		},
		completions = {
			lsp = { enabled = true },
		},
		ignore = function() return vim.bo.buftype == 'nofile' end,
	},
})

-- jakewvincent/mkdnflow.nvim
require('events').on_enter({ name = 'mkdnflow' })
