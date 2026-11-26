-- Visual-whitespace.nvim
local on_enter = require('events').on_enter

on_enter({
	name = 'visual-whitespace',
	opts = {
		enabled = true,
		match_types = {
			space = true,
			tab = true,
			nbsp = true,
			lead = false,
			trail = false,
		},
		list_chars = {
			space = vim.opt.listchars:get().space or '·',
			tab = vim.opt.listchars:get().tab or '→ ',
			nbsp = vim.opt.listchars:get().nbsp or '⎵',
		},
		fileformat_chars = {
			unix = '',
			mac = '←',
			dos = '',
		},
	},
	after = function(mod)
		local bind = vim.keymap.set

		bind({ 'n', 'v' }, '<leader>us', mod.toggle, { desc = 'Toggle visual whitespace' })
		bind('n', '<leader>uS', function()
			vim.notify(string.format('%s whitespace...', vim.o.list and 'Disabling' or 'Enabling'))
			vim.o.list = not vim.o.list
		end, { desc = 'Toggle whitespace' })
	end,
})
