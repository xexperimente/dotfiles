local abbr = vim.cmd.cnoreabbrev

-- Allow misspellings
abbr('qw', 'wq')
abbr('Wq', 'wq')
abbr('WQ', 'wq')
abbr('Qa', 'qa')
abbr('Bd', 'bd')
abbr('bD', 'bd')
abbr('Wqa', 'wqa')

local bind = function(mode, lhs, rhs, desc, params)
	local opts = params or {}

	opts.desc = desc or ''

	vim.keymap.set(mode, lhs, rhs, opts)
end

-- Cancel search highlight
bind('n', '<esc>', ':nohl<cr>:redraws!<cr><esc>', 'Hide search', { noremap = true, silent = true })
bind('n', '<leader><space>', ':let @/=""<cr>:redraws!<cr>', 'Clear search', { noremap = true, silent = true })

-- Hlsearch next/prev
bind('c', '<F3>', '<c-g>', 'Next search', { noremap = true })
bind('n', '<F3>', 'nzzzv', 'Next search', { noremap = true })
bind('c', '<S-F3>', '<c-t>', 'Previous search', { noremap = true })
bind('n', '<S-F3>', 'Nzzzv', 'Previous search', { noremap = true })

-- bind('n', '<c-f>', '/<c-r><c-w>', 'Search') --search word under cursor
bind('n', 'cn', '*``cgn', 'Change word (forward)') -- `:h gn`
bind('n', 'cN', '*``cgN', 'Change word (backward)') -- `:h gN`

-- Redo
bind('n', 'U', ':redo<cr>', 'Redo')

-- Keep selection after indent
bind('v', '>', '>gv', 'Increase selection indentation', { noremap = true })
bind('v', '<', '<gv', 'Decrease selection indentation', { noremap = true })

-- Selection like in Windows
bind('n', '<S-Up>', 'V')
bind('n', '<S-Down>', 'V')
bind('v', '<S-Up>', 'k')
bind('v', '<S-Down>', 'j')

bind('n', 'H', '^')
bind('n', 'L', '$')

-- Switch between windows.
-- bind('n', '<C-h>', '<C-w>h', 'Move to the left window', { remap = true })
-- bind('n', '<C-j>', '<C-w>j', 'Move to the bottom window', { remap = true })
-- bind('n', '<C-k>', '<C-w>k', 'Move to the top window', { remap = true })
-- bind('n', '<C-l>', '<C-w>l', 'Move to the right window', { remap = true })

-- Resize splits
bind('n', '<m-[>', '<cmd>vertical resize -5<cr>')
bind('n', '<m-]>', '<cmd>vertical resize +5<cr>')

-- Use <C-[> for native multicursor clear
bind('n', '<C-[>', function()
	local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
	vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, 'Clear cursors')

-- Show message log
bind('n', '<leader>m', function() require('functions').show_messages() end, 'Show messages')
bind('n', '<leader>M', 'g<', 'Show last message')

-- Show Neovim info - news.txt
bind('n', '<leader>i', '<cmd>vert bo help news.txt<cr>', 'Neovim news')

-- Use <Esc> to exit terminal mode
bind('t', '<Esc>', '<C-\\><C-n>', 'Exit terminal mode')

-- Plugins
bind('n', '<leader>pl', function() vim.pack.update() end, 'Update plugins')

-- Shortcuts
bind('n', '<a-f1>', '<cmd>Inspect<cr>', 'Inspect')

local function substitute_current_search()
	-- Get the last searched pattern (what you typed in / or flash.nvim)
	local pattern = vim.fn.getreg('/')

	if pattern == '' then
		vim.notify('No active search pattern found!', vim.log.levels.WARN)
		return
	end

	vim.ui.input({ prompt = "Substitute '" .. pattern .. "' with: " }, function(input)
		if not input or input == '' then
			vim.notify('Substitution cancelled', vim.log.levels.INFO)
			return
		end

		local cmd = string.format('%%s#%s#%s#gc', pattern, input)

		vim.cmd(cmd)
	end)
end

bind('n', '<leader>r', substitute_current_search, 'Replace current search')
