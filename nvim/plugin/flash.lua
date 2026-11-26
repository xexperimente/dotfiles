-- folke/flash.nvim
require('events').on_enter({
	name = 'flash',
	opts = {
		modes = {
			search = { enabled = false },
			treesitter = { label = { before = false, after = false } },
		},
		search = {
			exclude = {
				'notify',
				'cmp_menu',
				'noice',
				'flash_prompt',
				'blink-cmp-menu',
				function(win)
					-- exclude non-focusable windows
					return not vim.api.nvim_win_get_config(win).focusable
				end,
			},
		},
		prompt = {
			prefix = { { ' ', 'FlashPromptIcon' } },
			win_config = {
				border = 'single',
				width = 60,
				height = 1,
				row = -15,
				col = math.floor(vim.o.columns / 2) - 30,
				title = ' Flash ',
				title_pos = 'center',
			},
		},
		label = {
			rainbow = { enabled = false },
			style = 'eol',
			format = function(args)
				return {
					{ ' ', args.hl_group },
					{ args.match.label, args.hl_group },
					{ ' ', args.hl_group },
				}
			end,
		},
	},
	after = function(mod)
		local bind = vim.keymap.set
		local exp = vim.fn.expand

		local modes = { 'n', 'x', 'o' }
		local actions = { ['<M-i>'] = 'next', ['<M-o>'] = 'prev' }

		local function search_visual_selection_text()
			local selection = vim.fn.getreg('"')
			vim.cmd('normal! "ay')
			mod.jump({ pattern = vim.fn.getreg('a') })
			vim.fn.setreg('"', selection)
		end

		bind(modes, 's', mod.jump, { desc = 'Flash' })
		bind('n', '<c-f>', mod.jump, { desc = 'Flash' })
		bind('n', '<c-s-f>', function() mod.jump({ pattern = exp('<cword>') }) end, { desc = 'Flash search(cword)' })
		bind('v', '<c-f>', search_visual_selection_text, { desc = 'Flash search(selection)' })

		bind(modes, 's', mod.jump, { desc = 'Flash' })
		bind('c', '<c-s>', mod.toggle, { desc = 'Toggle Flash when searching' })

		bind({ 'o', 'x' }, 'R', mod.treesitter_search, { desc = 'Treesitter Search' })
		bind(modes, '<M-i>', function() mod.treesitter({ actions = actions }) end, { desc = 'Incremental selection' })
	end,
})
