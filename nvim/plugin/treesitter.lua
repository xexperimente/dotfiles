-- nvim-treesitter
require('events').on_enter({
	name = 'nvim-treesitter',
	after = function()
		local init = vim.api.nvim_get_runtime_file('lua/nvim-treesitter/init.lua', false)[1]
		if init then vim.opt.runtimepath:prepend(vim.fn.fnamemodify(init, ':h:h:h') .. '/runtime') end
	end,
})
