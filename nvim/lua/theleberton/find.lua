-- :find uses ripgrep to list files (respects .gitignore)
function _G.rgFindFiles(arg, _)
	local files = vim.fn.systemlist('rg --files --hidden --color=never --glob=!.git')
	if arg == '' then
		return files
	end
	return vim.fn.matchfuzzy(files, arg)
end

vim.opt.findfunc    = 'v:lua.rgFindFiles'
vim.opt.wildoptions = 'pum,fuzzy'
vim.opt.wildmode    = 'noselect:lastused,full'

local live_cmds = { find = true, fin = true, b = true, buffer = true, e = true,
					edit = true, h = true, help = true}

local function wantsLiveCompletion()
	local cmd = vim.fn.getcmdline():match('^%s*(%a+)%s')
	return live_cmds[cmd] ~= nil
end

-- show candidates while typing in the cmdline
vim.api.nvim_create_autocmd('CmdlineChanged', {
	desc     = 'Auto-trigger cmdline completion',
	pattern  = ':',
	callback = function()
		if wantsLiveCompletion() then
			vim.fn.wildtrigger()
		end
	end
})

-- open quickfix after :grep
vim.api.nvim_create_autocmd('QuickFixCmdPost', {
	desc    = 'Open quickfix after grep',
	pattern = 'grep',
	command = 'cwindow',
})
