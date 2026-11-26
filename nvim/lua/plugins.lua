local function gh(plugin) return 'https://github.com/' .. plugin end

vim.pack.add({
	-- Snacks picker | dashboard | explorer
	gh('folke/snacks.nvim'),
	-- Completion
	gh('saghen/blink.lib'),
	gh('saghen/blink.cmp'),
	gh('saghen/blink.indent'),
	-- Treesitter
	gh('nvim-treesitter/nvim-treesitter'),
	gh('nvim-treesitter/nvim-treesitter-context'),
	gh('nvim-treesitter/nvim-treesitter-textobjects'),
	-- LSP
	gh('r4ppz/lspeek.nvim'),
	gh('lewis6991/hover.nvim'),
	-- Lint and format
	gh('mfussenegger/nvim-lint'),
	gh('stevearc/conform.nvim'),
	-- Mini.nvim
	gh('nvim-mini/mini.clue'),
	gh('nvim-mini/mini.ai'),
	gh('nvim-mini/mini.bracketed'),
	gh('nvim-mini/mini.cursorword'),
	gh('nvim-mini/mini.diff'),
	gh('nvim-mini/mini-git'),
	gh('nvim-mini/mini.icons'),
	gh('nvim-mini/mini.move'),
	gh('nvim-mini/mini.splitjoin'),
	gh('nvim-mini/mini.surround'),
	gh('nvim-mini/mini.hipatterns'),
	-- Quality of life improvements
	gh('mcauley-penney/visual-whitespace.nvim'),
	gh('nemanjamalesija/smart-paste.nvim'),
	gh('gbprod/yanky.nvim'),
	gh('jake-stewart/multicursor.nvim'),
	-- Diffs
	gh('sindrets/diffview.nvim'),
	-- Markdown
	gh('MeanderingProgrammer/render-markdown.nvim'),
	gh('jakewvincent/mkdnflow.nvim'),
	-- UI
	gh('lewis6991/satellite.nvim'),
	gh('stevearc/quicker.nvim'),
	gh('monkoose/matchparen.nvim'),
	gh('folke/flash.nvim'),
	gh('williamboman/mason.nvim'),
	-- Debugging
	gh('mfussenegger/nvim-dap'),
	gh('igorlfs/nvim-dap-view'),
	gh('theHamsta/nvim-dap-virtual-text'),
})
