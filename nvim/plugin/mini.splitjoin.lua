-- mini-nvim/mini.splitjoin
require('events').on_enter({
	name = 'mini.splitjoin',
	after = function(mod)
		local bind = vim.keymap.set

		bind('n', '<leader>uj', mod.toggle, { desc = 'Toggle splitjoin' })
		bind('n', 'J', mod.toggle, { desc = 'Toggle splitjoin' })
	end,
})
