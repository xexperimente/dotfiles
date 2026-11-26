local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

local function has_code_action(timeout_ms)
	timeout_ms = timeout_ms or 500
	local bufnr = vim.api.nvim_get_current_buf()
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	row = row - 1 -- 0-indexed; col is already 0-indexed

	-- Zero-width range at the cursor (handles UTF-16 offsets for you)
	local params = vim.lsp.util.make_range_params(0, 'utf-16')

	-- Only diagnostics that contain the cursor position
	local diagnostics = {}
	for _, d in ipairs(vim.diagnostic.get(bufnr)) do
		local end_lnum = d.end_lnum or d.lnum
		local end_col = d.end_col or d.col
		local after_start = row > d.lnum or (row == d.lnum and col >= d.col)
		local before_end = row < end_lnum or (row == end_lnum and col <= end_col)
		if after_start and before_end then
			table.insert(diagnostics, d.user_data and d.user_data.lsp or {
				range = {
					start = { line = d.lnum, character = d.col },
					['end'] = { line = end_lnum, character = end_col },
				},
				message = d.message,
				severity = d.severity,
				code = d.code,
				source = d.source,
			})
		end
	end
	---@diagnostic disable-next-line: inject-field
	params.context = { diagnostics = diagnostics }

	local results = vim.lsp.buf_request_sync(bufnr, 'textDocument/codeAction', params, timeout_ms)
	if not results then return false end

	for _, res in pairs(results) do
		if res.result and not vim.tbl_isempty(res.result) then return true end
	end
	return false
end

--- Returns if current line has diagnostics
--- @return boolean
local function has_diags()
	local line = vim.api.nvim_win_get_cursor(0)[1] - 1
	return #vim.diagnostic.get(0, { lnum = line }) > 0
end

autocmd('MenuPopup', {
	group = augroup('popupmenu', {}),
	pattern = '*',
	callback = function()
		local cword = vim.fn.expand('<cword>')
		vim.cmd([[
			aunmenu PopUp
			autocmd! nvim.popupmenu

			anoremenu PopUp.Definition              <cmd>lua Snacks.picker.lsp_definitions()<CR>
			anoremenu PopUp.References              <cmd>lua Snacks.picker.lsp_references()<CR>
			anoremenu PopUp.Implementation          <cmd>lua Snacks.picker.lsp_implementations()<CR>
			"anoremenu PopUp.Declaration             <cmd>lua vim.lsp.buf.declaration()<CR>
			anoremenu PopUp.Code\ Action            <cmd>lua vim.lsp.buf.code_action()<CR>
			anoremenu PopUp.-1-                     <nop>
			anoremenu PopUp.Show\ Diagnostics       <cmd>lua vim.diagnostic.open_float()<CR>
			anoremenu PopUp.Find\ symbol            <cmd>lua vim.lsp.buf.workspace_symbol(vim.fn.expand('<cword>'))<CR>

			anoremenu PopUp.-2-                     <nop>
			"anoremenu PopUp.Open\ in\ web\ browser  gx
			anoremenu PopUp.Inspect                 <cmd>Inspect<CR>
			nnoremenu PopUp.Select\ All             ggVG
			vnoremenu PopUp.Select\ All             gg0oG$
			"inoremenu PopUp.Select\ All             <C-Home><C-O>VG
			anoremenu PopUp.-3-                     <nop>
			vnoremenu PopUp.Cut                     "+x
			vnoremenu PopUp.Copy                    "+y
			anoremenu PopUp.Paste                   "+gP
			vnoremenu PopUp.Paste                   "+P
			vnoremenu PopUp.Delete                  "_x
		]])

		-- LSP
		if cword == '' then
			local methodMap = {
				['textDocument/definition'] = 'amenu disable PopUp.Definition',
				['textDocument/references'] = 'amenu disable PopUp.References',
				['textDocument/implementation'] = 'amenu disable PopUp.Implementation',
			}

			for method, cmd in pairs(methodMap) do
				if #vim.lsp.get_clients({ bufnr = 0, method = method }) == 0 then vim.cmd(cmd) end
			end
		end

		if not has_diags() then vim.cmd([[amenu disable PopUp.Show\ Diagnostics]]) end

		if not has_code_action(100) then vim.cmd([[amenu disable PopUp.Code\ Action]]) end
	end,
})
