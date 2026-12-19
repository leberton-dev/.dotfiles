vim.opt.termguicolors = true

vim.opt.number         = true  		-- line number
vim.opt.relativenumber = true 		-- relative line number
vim.opt.cursorline     = true 		-- highlight current line
vim.opt.wrap           = false 		-- do not wrap lines by default
vim.opt.scrolloff      = 10			-- keep x lines above/below cursor
vim.opt.sidescrolloff  = 10			-- keep x lines to left/right of cursor

vim.opt.tabstop        = 4			-- tabwidth
vim.opt.shiftwidth     = 4			-- indent width
vim.opt.softtabstop    = 4			-- soft tab stop not tabs on tab/backspace
vim.opt.expandtab      = false		-- use spaces instead of tabs
vim.opt.smartindent    = true		-- smart auto-indent
vim.opt.autoindent     = true		-- copy indent from current line

vim.opt.ignorecase     = true		-- case insensitive search
vim.opt.smartcase      = true		-- case sensitive if uppercase in string
vim.opt.hlsearch       = true		-- highlight search matches
vim.opt.incsearch      = true		-- show matches as you type

vim.opt.colorcolumn    = "80"		-- show a column at x position chars
vim.opt.showmatch      = true		-- highlights matching brackets
vim.opt.cmdheight      = 1			-- single line command line
vim.opt.completeopt    = "fuzzy,menuone,noselect,popup" -- completion options
vim.opt.complete       = '.,w,b,u'
vim.opt.showmode       = true
vim.opt.laststatus     = 3
vim.opt.statusline     = ' %f %m%r%= %y %l:%c %P '
vim.opt.pumheight      = 10			-- popup menu height
vim.opt.pumblend       = 10			-- popup menu transparency
vim.opt.pumborder      = "rounded"	-- popup border style
vim.opt.winblend       = 0			-- floating window transparency
vim.opt.winborder      = "rounded"	-- flating window style
vim.opt.conceallevel   = 0			-- do not hide markup
vim.opt.concealcursor  = ""			-- do not hide cursorline in markup
vim.opt.splitbelow     = true		-- decide direction of horizontal splits
vim.opt.splitright     = true		-- decide direction of vertical splits

vim.opt.backup         = false		-- do not create a backup file
vim.opt.writebackup    = false		-- do not write to a backup
vim.opt.swapfile       = false		-- do not create a swapfile
vim.opt.undofile       = true		-- do create an undofile

vim.opt.grepprg = 'rg --vimgrep --smart-case'
vim.opt.grepformat = '%f:%l:%c:%m'
vim.opt.clipboard = 'unnamedplus'

vim.opt.list = true
vim.opt.listchars = {
        tab = '\u{f101} ',
        trail = '\u{f444}',
        nbsp = '\u{f1050}',
}

require("vim._core.ui2").enable({})
