-- stevearc/quicker.nvim
local on_enter = require('events').on_enter

function _G.filter_text()
	if vim.bo.buftype ~= 'quickfix' then return '' end

	-- Get the title of the current quickfix list
	local qf_info = vim.fn.getqflist({ title = 0 })
	local title = qf_info.title or ''

	-- cfilter sets titles like ":Cfilter /your_pattern/" or ":Cfilter! /your_pattern/"
	if title:match('^:Cfilter') or title:match('^:Lfilter') then
		local pattern = title:match('/(.*)/')
		if pattern then
			local is_inverted = title:match('!') and '!' or ''
			return 'Filter' .. is_inverted .. ': ' .. pattern
		end
	end

	return ''
end

on_enter({
	name = 'quicker',
	opts = {
		opts = {
			signcolumn = 'no',
		},
		borders = {
			vert = '|',
		},
		on_qf = function(bufnr)
			local winid = vim.fn.bufwinid(bufnr)
			vim.api.nvim_win_call(winid, function()
				-- vim.opt_local.listchars:append({ space = ' ' })
				vim.wo.statusline = ' %#FloatTitle#%q%#StatusLine#%* %= %{v:lua.filter_text()} | %l/%L'

				vim.cmd('redrawstatus')
			end)
		end,
	},
	after = function(mod)
		local bind = vim.keymap.set

		bind('n', '<leader>xq', function() mod.toggle() end, { desc = 'Toggle quickfix' })
		bind('n', '<leader>xl', function() mod.toggle({ loclist = true }) end, { desc = 'Toggle loclist list' })
		bind('n', '>', function() mod.expand({ add_to_existing = true }) end, { desc = 'Expand context' })
		bind('n', '<', function() mod.collapse() end, { desc = 'Collapse context' })
	end,
})
