local on_enter = require('events').on_enter

on_enter({
	name = 'blink.indent',
	opts = {
		blocked = {
			filetypes = { 'snacks_picker_preview', include_defaults = true },
		},
		static = {
			enabled = false,
		},
		scope = {
			highlights = { 'BlinkIndentScope' },
		},
	},
	after = function(mod)
		vim.keymap.set('n', '<leader>ui', function()
			local enabled = mod.is_enabled()
			mod.enable(not enabled)
		end, { desc = 'Toggle indent guides' })
	end,
})
