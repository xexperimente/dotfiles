-- lewis6991/hover.nvim
local on_event = require('events').on_event

on_event('BufEnter', {
	name = 'hover',
	after = function(mod)
		mod.config({
			providers = {
				'hover.providers.diagnostic',
				'hover.providers.lsp',
				'hover.providers.dap',
				'hover.providers.dictionary',
			},
		})
		local bind = vim.keymap.set

		bind('n', 'K', function() mod.open() end, { desc = 'hover.nvim' })
		bind('n', 'gK', function() mod.enter() end, { desc = 'hover.nvim (enter)' })
		bind('n', '<C-PageUp>', function() mod.switch('previous') end, { desc = 'hover.nvim (previous source)' })
		bind('n', '<C-PageDown>', function() mod.switch('next') end, { desc = 'hover.nvim (next source)' })
	end,
})
