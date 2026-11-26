---@type vim.lsp.Config
return {
	cmd = {
		'nu',
		'--no-config-file',
		'--lsp',
	},
	filetypes = { 'nu' },
}
