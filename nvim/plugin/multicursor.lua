-- jake-stewart/ulticursor.nvim
local on_enter = require('events').on_enter

on_enter({
	name = 'multicursor-nvim',
	after = function(mod)
		local bind = vim.keymap.set

		-- Add or skip cursor above/below the main cursor.
		bind({ 'n', 'x' }, '<C-M-up>', function() mod.lineAddCursor(-1) end)
		bind({ 'n', 'x' }, '<C-M-down>', function() mod.lineAddCursor(1) end)
		bind({ 'n', 'x' }, '<C-M-B>', function() mod.lineSkipCursor(-1) end)
		-- bind({ 'n', 'x' }, '<C-M-S>', function() mod.lineSkipCursor(1) end)

		-- Add or skip adding a new cursor by matching word/selection
		bind({ 'n', 'x' }, '<C-N>', function() mod.matchAddCursor(1) end)
		bind({ 'n', 'x' }, '<C-U>', function() mod.matchSkipCursor(-1) end)
		bind({ 'n', 'x' }, '<C-S>', function() mod.matchSkipCursor(1) end)

		-- Increment/decrement sequences, treating all cursors as one sequence.
		bind({ 'n', 'x' }, 'g<C-a>', mod.sequenceIncrement)
		bind({ 'n', 'x' }, 'g<C-x>', mod.sequenceDecrement)

		-- Mappings defined in a keymap layer only apply when there are
		-- multiple cursors. This lets you have overlapping mappings.
		mod.addKeymapLayer(function(layerSet)
			-- Delete the main cursor.
			layerSet({ 'n', 'x' }, '<leader>x', mod.deleteCursor)

			-- Enable and clear cursors using escape.
			layerSet('n', '<esc>', function()
				if not mod.cursorsEnabled() then
					mod.enableCursors()
				else
					mod.clearCursors()
				end
			end)
		end)

		-- Customize how cursors look.
		vim.api.nvim_set_hl(0, 'MultiCursorCursor', { link = 'Cursor' })
		vim.api.nvim_set_hl(0, 'MultiCursorVisual', { link = 'Visual' })
		vim.api.nvim_set_hl(0, 'MultiCursorDisabledCursor', { link = 'Visual' })
		vim.api.nvim_set_hl(0, 'MultiCursorDisabledVisual', { link = 'Visual' })
	end,
})
