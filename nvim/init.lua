vim.loader.enable(true)

require('options')
require('keybinds')
require('autocmds')
require('lsp')
require('statusline')
require('tabline')
require('plugins')

vim.cmd.colorscheme('rosepine-dawn')

require('vim._core.ui2').enable()
