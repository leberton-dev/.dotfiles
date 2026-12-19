vim.pack.add({
	{ src = 'https://github.com/blazkowolf/gruber-darker.nvim' },
	{ src = 'https://github.com/folke/which-key.nvim' },
	-- Oil
	{ src = 'https://github.com/stevearc/oil.nvim' },
	{ src = 'https://github.com/refractalize/oil-git-status.nvim',        config = true },
	-- Git (neogit needs pleany)
	{ src = 'https://github.com/nvim-lua/plenary.nvim' },
	{ src = 'https://github.com/NeogitOrg/neogit' },
	-- compile mode (Emacs M-x compile)
	{
		src = 'https://github.com/ej-shafran/compile-mode.nvim',
		version = vim.version.range('5.*'),
	},
	{ src =  'https://github.com/m00qek/baleia.nvim', version = 'v1.3.0'},

	-- UI
	{ src = 'https://github.com/nvim-tree/nvim-web-devicons' },
})

vim.cmd 'packadd nvim.undotree'
vim.cmd 'colorscheme gruber-darker'

require('oil').setup({
	win_options = {
		signcolumn = "yes:2",
	}
})
require('oil-git-status').setup()
require('which-key').setup()
require('neogit').setup({
	kind = 'replace',          -- open in the current window, like magit
})
-- compile mode (Emacs M-x compile)
vim.g.compile_mode = {
	default_command = "",
	ansi_color = { kind = "render" },
	focus_compilation_buffer = true,
}
