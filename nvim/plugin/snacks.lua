require('snacks').setup({
	indent = { enabled = false },
	scroll = { enabled = false },
	picker = {
		enabled = true,
		sources = {
			files = {
				hidden = true,
				exclude = {
					'.vs',
					'.clice',
					'zig-out',
					'node_modules',
					'vendor',
					'vcpkg_installed',
					'build',
					'target',
					'out',
					'.cache',
				},
			},
			grep = {
				hidden = true,
				exclude = {
					'.svn',
					'.cache',
					'.clice',
					'.vs',
				},
			},
			explorer = {
				tree = true,
				auto_close = true,
				git_status = false,
				layout = { preset = 'vertical', preview = false, layout = { backdrop = 90 } },
			},
		},
	},
	notifier = { enabled = true },
	statuscolumn = {
		enabled = true,
		left = { 'mark', 'sign' },
		right = { 'fold', 'git' },
		folds = { open = true, git_hl = true },
		git = { patterns = { 'GitSign', 'MiniDiffSign' } },
		refresh = 50, -- refresh at most every 50ms
	},
	terminal = {
		win = {
			position = 'float',
			border = vim.g.winborder,
			style = 'terminal',
			wo = { winbar = '', statusline = '' },
			title = ' Terminal ',
			backdrop = 95,
		},
		interactive = true,
	},
	words = { enabled = true },
	dashboard = {
		width = 80,
		preset = {
			header = require('icons').art,
			keys = {
				{ key = 'r', desc = 'Recent Files', action = ':lua Snacks.picker.recent({ cwd= true})', icon = '' },
				{
					key = 'u',
					desc = 'Update plugins',
					action = ':lua vim.pack.update(nil, { force = true})',
					icon = '',
				},
				{ key = 'q', desc = 'Quit', action = ':qa', icon = '' },
			},
		},
		sections = {
			{ section = 'header' },
			{ section = 'recent_files', cwd = true, padding = 1 },
			{ section = 'keys', gap = 0 },
			function()
				local startup_time = string.format('%sms', vim.g.nvim_startup_time or '0')

				return {
					align = 'center',
					text = {
						{ 'Loaded in ', hl = 'SnacksDashboardDir' },
						{ startup_time, hl = 'SnacksDashboardKey' },
					},
				}
			end,
		},
		formats = {
			icon = function(_) return '' end,
			file = require('functions').dashboard_file_format,
			key = function(item)
				return { { '[ ', hl = 'Whitespace' }, { item.key, hl = 'key' }, { ' ]', hl = 'Whitespace' } }
			end,
		},
	},
	styles = {
		notification_history = { width = 0.8, keys = { ['<Esc>'] = 'close' } },
		scratch = { keys = { ['<Esc>'] = 'close' }, wo = { winhighlight = 'NormalFloat:NormalFloat' } },
		input = { row = 36, wo = { winhighlight = 'FloatBorder:FloatBorder' } },
		terminal = { wo = { winhighlight = 'NormalFloat:Normal,FloatBorder:Border' } },
	},
})

local pick = Snacks.picker
local bind = function(mode, lhs, rhs, opts)
	vim.keymap.set(mode, lhs, rhs, type(opts) == 'table' and opts or { desc = opts })
end

local keybinds = {
	leader = {
		-- Top Pickers & Explorer
		{ ',', pick.buffers, 'Buffers' },
		{ '/', pick.grep, 'Grep' },
		{ ':', pick.command_history, 'Command history' },
		{ 'e', pick.explorer, 'Explorer' },
		{ 'n', pick.notifications, 'Notifier history' },
		{ 'N', function() Snacks.notifier.show_history() end, 'Notifier history' },
		{ '.', function() Snacks.scratch.open() end, 'Scratch buffer' },
		{ ';', function() Snacks.scratch.select() end, 'Select scratch buffer' },
		-- find
		{ 'fb', pick.buffers, 'Buffers' },
		{ 'ff', pick.files, 'Find files' },
		{ 'fg', pick.git_files, 'Find git files' },
		{ 'fp', pick.projects, 'Projects' },
		{ 'fc', function() pick.files({ cwd = vim.fn.stdpath('config') }) end, 'Find in config' },
		{ 'fr', function() pick.recent({ filter = { cwd = true } }) end, 'Recent(cwd)' },
		{ 'fR', pick.recent, 'Recent' },
		-- git
		{ 'gb', pick.git_branches, 'Git branches' },
		{ 'gl', pick.git_log, 'Git log' },
		{ 'gL', pick.git_log_line, 'Git log line' },
		{ 'gs', pick.git_status, 'Git status' },
		{ 'gS', pick.git_stash, 'Git stash' },
		{ 'gd', pick.git_diff, 'Git diff (Hunks)' },
		{ 'gf', pick.git_log_file, 'Git log file' },
		-- grep
		{ 'sb', pick.lines, 'Buffer lines' },
		{ 'sB', pick.grep_buffers, 'Grep open buffers' },
		{ 'sg', pick.grep, 'Grep' },
		-- search
		{ 's"', pick.registers, 'Registers' },
		{ 's/', pick.search_history, 'Search history' },
		{ 'sa', pick.autocmds, 'Autocmds' },
		{ 'sb', pick.lines, 'Buffer lines' },
		{ 'sc', pick.command_history, 'Command history' },
		{ 'sC', pick.commands, 'Commands' },
		{ 'sd', pick.diagnostics, 'Diagnostics' },
		{ 'sD', pick.diagnostics_buffer, 'Buffer diagnostics' },
		{ 'sh', pick.help, 'Help pages' },
		{ 'sH', pick.highlights, 'Highlights' },
		{ 'si', pick.icons, 'Icons' },
		{ 'sj', pick.jumps, 'Jumps' },
		{ 'sk', pick.keymaps, 'Keymaps' },
		{ 'sl', pick.loclist, 'Location list' },
		{ 'sm', pick.marks, 'Marks' },
		{ 'sM', pick.man, 'Man pages' },
		{ 'sq', pick.qflist, 'Quickfix list' },
		{ 'sR', pick.resume, 'Resume' },
		{ 'su', pick.undo, 'Undo history' },
		{ 'st', pick.colorschemes, 'Themes' },
		-- Buffers
		{ 'bD', function() Snacks.bufdelete.other() end, 'Delete other buffers' },
		{ 'bd', function() Snacks.bufdelete.delete() end, 'Delete buffer' },
		{ 'bx', function() Snacks.bufdelete.all() end, 'Delete all buffers' },
		-- LSP
		{ 'ss', pick.lsp_symbols, 'LSP symbols' },
		{ 'sS', pick.lsp_workspace_symbols, 'LSP workspace symbols' },
		{ 'cL', pick.lsp_config, 'Lsp info' },
		{ 'cR', Snacks.rename.rename_file, 'Rename file' },
		-- Terminal
		{ 't', function() Snacks.terminal.toggle(nil, { win = { position = 'float' } }) end, 'Open terminal' },
		{ 'T', function() Snacks.terminal.open(nil, { win = { position = 'right' } }) end, 'Open terminal(right)' },
		-- Zen
		{ 'z', function() Snacks.zen.zoom() end, 'Toggle zoom' },
		{ 'Z', function() Snacks.zen.zen() end, 'Toggle zen' },
	},
	global = {
		-- LSP
		{ 'gd', pick.lsp_definitions, 'Goto definition' },
		{ 'gD', pick.lsp_declarations, 'Goto declaration' },
		{ 'grr', pick.lsp_references, { nowait = true, desc = 'References' } },
		{ 'gri', pick.lsp_implementations, 'Goto implementation' },
		{ 'grt', pick.lsp_type_definitions, 'Goto type definition' },
		{ 'gai', pick.lsp_incoming_calls, 'Calls incoming' },
		{ 'gao', pick.lsp_outgoing_calls, 'Calls outgoing' },
		{ 'grn', Snacks.rename.rename_file, 'Rename file' },
		-- Visual Studio LSP binds
		{ '<f12>', pick.lsp_definitions, 'Goto definition' },
		{ '<s-f12>', pick.lsp_references, 'References' },
	},
}

-- Grep
bind({ 'n', 'x' }, '<leader>sw', pick.grep_word, 'Visual selection or word')

-- Terminal
bind({ 'n', 't' }, '<c-_>', Snacks.terminal.toggle, 'Toggle terminal')
bind({ 'n', 't' }, '<c-/>', Snacks.terminal.toggle, 'Toggle terminal')

-- Map leader keybinds
for type, maps in pairs(keybinds) do
	for _, val in pairs(maps) do
		local map = val[1]

		if type == 'leader' then map = '<leader>' .. val[1] end

		bind('n', map, val[2], val[3])
	end
end
