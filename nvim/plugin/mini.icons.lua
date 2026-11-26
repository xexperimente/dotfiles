-- mini-nvim/mini.icons
require('events').on_enter({
	name = 'mini.icons',
	opts = {
		file = {
			['README.md'] = { glyph = '', hl = 'MiniIconsRed' },
		},
		extension = {
			md = { glyph = '', hl = 'MiniIconsRed' },
		},
	},
	after = function(mod) mod.mock_nvim_web_devicons() end,
})
