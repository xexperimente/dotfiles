-- mini-nvim/mini.ai
local setup_on_event = require('events').on_event

setup_on_event('BufReadPre', {
	name = 'mini.ai',
	opts = function()
		local miniai = require('mini.ai').gen_spec

		return {
			n_lines = 300,
			custom_textobjects = {
				f = miniai.treesitter({ a = '@function.outer', i = '@function.inner' }, {}),
				c = miniai.treesitter({ a = '@class.outer', i = '@class.inner' }, {}),
				s = miniai.treesitter({ a = '@local.scope', i = '@local.scope' }, {}),
				a = miniai.treesitter({ a = '@parameter.outer', i = '@parameter.inner' }, {}),
				o = miniai.treesitter({ a = '@loop.outer', i = '@loop.inner' }, {}),
			},
			-- Disable error feedback.
			silent = true,
			-- Don't use the previous or next text object.
			search_method = 'cover',
			mappings = {
				-- Disable next/last variants.
				around_next = '',
				inside_next = '',
				around_last = '',
				inside_last = '',
			},
		}
	end,
})
