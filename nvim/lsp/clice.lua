---@type vim.lsp.Config
return {
	cmd = { 'clice', 'serve' },
	cmd_env = { CLICE_LOG_LEVEL = 'warn' },
	filetypes = { 'c', 'cpp', 'cuda' },
	root_markers = { 'clice.toml', 'compile_commands.json', '.git' },
	init_options = {
		diagnostics = {
			clang_tidy = true,
			slow_clang_tidy_checks = true,
		},
	},
}
