local M = {}

---@class PluginSpec
---@field name string Plugin name
---@field opts? table|fun():table Optional configuration
---@field after? fun(module):nil Optional function to run after setup
---@field pattern? string Event pattern

---@param event vim.api.keyset.events|vim.api.keyset.events[]
---@param plugin PluginSpec
local setup_on_event = function(event, plugin)
	vim.api.nvim_create_autocmd(event, {
		pattern = plugin.pattern or '*',
		once = true,
		callback = function()
			local mod = require(plugin.name)

			if type(mod.setup) == 'function' then
				local opts = type(plugin.opts) == 'function' and plugin.opts() or plugin.opts
				mod.setup(opts or {})
			end

			if plugin.after then vim.schedule(function() plugin.after(mod) end) end
		end,
	})
end

--- Helper function to configure plugin on specific event
---
---@param event vim.api.keyset.events|vim.api.keyset.events[]
---@param plugin PluginSpec
function M.on_event(event, plugin) setup_on_event(event, plugin) end

--- Helper function to configure plugin on UIEnter event
---
---@param plugin PluginSpec
function M.on_enter(plugin) setup_on_event('UIEnter', plugin) end

return M
