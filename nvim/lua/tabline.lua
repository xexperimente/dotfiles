-- Constants
local MAX_NAME_LENGTH = 20
local TRUNCATE_TO = 17

---Get display name for a buffer
---@param bufnr integer
---@return string name
local function get_buf_info(bufnr)
	local bufname = vim.api.nvim_buf_get_name(bufnr)
	local buftype = vim.bo[bufnr].buftype
	local filetype = vim.bo[bufnr].filetype

	-- Handle special buffer types
	if buftype == 'terminal' then return 'Terminal' end
	if filetype == 'checkhealth' then return 'Checkhealth' end
	if filetype == 'nvim-pack' then return 'Pack' end

	if bufname == '' then return 'Tab' end

	local filename = vim.fn.fnamemodify(bufname, ':t')

	-- Truncate long filenames
	if #filename > MAX_NAME_LENGTH then filename = filename:sub(1, TRUNCATE_TO) .. '…' end

	return filename
end

---Render a single tab
---@param tabnr integer
---@param is_active boolean
---@return string
local function render_tab(tabnr, is_active)
	local buflist = vim.fn.tabpagebuflist(tabnr)
	local winnr = vim.fn.tabpagewinnr(tabnr)
	local bufnr = buflist[winnr]

	if not bufnr then return '' end

	local filename = get_buf_info(bufnr)

	-- Build the tab content
	local title = ' ' .. filename .. ' '

	-- Select highlight groups based on active state
	local tab_hl = is_active and '%#TabLineActive#' or '%#TabLineInactive#'
	local sep_hl = is_active and '%#TabLineSepActive#' or '%#TabLineSepInactive#'

	-- Build clickable tab with separators
	return string.format('%%%dT%s%s%s%s %%T', tabnr, sep_hl, tab_hl, title, sep_hl)
end

---Render the complete tabline
---@return string
function _CustomTabline()
	local ok, result = pcall(function()
		local parts = {}
		local current_tab = vim.fn.tabpagenr()
		local tab_count = vim.fn.tabpagenr('$')

		for tabnr = 1, tab_count do
			local is_active = tabnr == current_tab
			parts[#parts + 1] = render_tab(tabnr, is_active)
		end

		return table.concat(parts) .. '%#TabLineFill#'
	end)

	if not ok then return '%#TabLineFill#' end
	return result
end

vim.o.showtabline = 1
vim.o.tabline = '%!v:lua._CustomTabline()'
