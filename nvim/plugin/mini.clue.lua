-- mini-nvim/mini.clue
require('events').on_enter({
	name = 'mini.clue',
	opts = function()
		local mod = require('mini.clue')

		return {
			triggers = {
				-- Builtins.
				{ mode = { 'n', 'x' }, keys = 'g' },
				{ mode = { 'n', 'x' }, keys = '`' },
				{ mode = { 'n', 'x' }, keys = '"' },
				{ mode = { 'i', 'c' }, keys = '<C-r>' },
				{ mode = 'n', keys = '<C-w>' },
				{ mode = 'i', keys = '<C-x>' },
				{ mode = 'n', keys = 'z' },
				{ mode = 'n', keys = 'Z' },
				-- Leader triggers.
				{ mode = { 'n', 'x' }, keys = '<leader>' },
				-- Moving between stuff.
				{ mode = 'n', keys = '[' },
				{ mode = 'n', keys = ']' },
			},
			clues = {
				-- Leader/movement groups.
				-- { mode = { 'n', 'x' }, keys = '<leader>a', desc = '+ai' },
				{ mode = { 'n', 'x' }, keys = '<leader>c', desc = 'Code ' },
				{ mode = { 'n', 'x' }, keys = '<leader>f', desc = 'Find ' },
				{ mode = 'n', keys = '<leader>b', desc = 'Buffers ' },
				{ mode = 'n', keys = '<leader>d', desc = 'Diff ' },
				{ mode = 'n', keys = '<leader>p', desc = 'Plugins ' },
				{ mode = 'n', keys = '<leader>t', desc = 'Tabs ' },
				{ mode = 'n', keys = '<leader>x', desc = 'Loclist/Quickfix ' },
				{ mode = 'n', keys = '<leader>u', desc = 'Toggle ' },
				{ mode = 'n', keys = '<leader>g', desc = 'Git ' },
				{ mode = 'n', keys = '<leader>s', desc = 'Pickers ' },
				{ mode = 'n', keys = '[', desc = 'Prev ' },
				{ mode = 'n', keys = ']', desc = 'Next ' },
				{ mode = 'n', keys = 'zu', desc = 'Undo spelling command' },
				{ mode = 'n', keys = 'ZZ', desc = 'Save and close' },
				{ mode = 'n', keys = 'ZR', desc = 'Restart' },
				{ mode = 'n', keys = 'ZQ', desc = 'Force quit' },
				-- Builtins.
				mod.gen_clues.g(),
				mod.gen_clues.marks(),
				mod.gen_clues.registers(),
				mod.gen_clues.windows(),
				mod.gen_clues.z(),
			},
			window = {
				delay = 500,
				-- scroll_down = '<C-f>',
				-- scroll_up = '<C-b>',
				config = function(bufnr)
					local max_width = 0
					for _, line in ipairs(vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)) do
						max_width = math.max(max_width, vim.fn.strchars(line))
					end

					-- Keep some right padding.
					max_width = max_width + 2

					return {
						border = vim.g.winborder,
						-- Dynamic width capped at 70.
						width = math.min(70, max_width),
					}
				end,
			},
		}
	end,
})
