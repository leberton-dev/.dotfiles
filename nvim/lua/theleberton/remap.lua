vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = "Open parent directory" })

vim.keymap.set('n', '<leader>u', '<CMD>Undotree<CR>', { desc = "Toggle Undotree" })

vim.keymap.set('n', '<C-c>c', '<CMD>Compile<CR>',   { desc = "Compile" })
vim.keymap.set('n', '<C-c>r', '<CMD>Recompile<CR>', { desc = "Recompile" })

vim.keymap.set('n', '<C-c>ms', '<CMD>Neogit<CR>', { desc = "Git status" })
vim.keymap.set('n', '<C-c>ml', '<CMD>Neogit log<CR>', { desc = "Git log" })

vim.keymap.set('n', '<C-f>', ':find ', { desc = "Find files" })
vim.keymap.set('n', '<C-g>', ':grep! ', { desc = "Grep files" })
vim.keymap.set('n', '<C-s>', function()
	vim.cmd('grep! -w ' .. vim.fn.shellescape(vim.fn.expand('<cword>')))
end, { desc = 'Grep under cursor' })
