local opts = { noremap = true, silent = true }

-- Open file prompt with current path
vim.keymap.set('n', '<leader>ew', ':e <C-R>=expand("%:p:h") . "/"<CR><CR>', opts)
vim.keymap.set('n', '<leader>e', ':e <C-R>=expand("%:p:h") . "/"<CR>', { noremap = true })

-- Open config
vim.keymap.set('n', '<leader>ev', ':e $MYVIMRC<CR>', opts)
vim.keymap.set('i', 'jk', '<Esc>', opts)

-- Copy and paste to os clipboard
-- http://vim.wikia.com/wiki/Accessing_the_system_clipboard
-- http://www.economyofeffort.com/2013/07/29/reattach-to-user-namespace-the-fix-for-your-tmux-in-os-x-woes/
-- https://robots.thoughtbot.com/how-to-copy-and-paste-with-tmux-on-mac-os-x
vim.keymap.set('n', '<leader>cfn', ':let @+=expand("%").":". line(".")<CR>', opts)

-- Moving around, tabs, windows and buffers
-- nnoremap j gj
vim.keymap.set('n', 'j', 'gj', opts)
-- nnoremap k gk
vim.keymap.set('n', 'k', 'gk', opts)


vim.cmd('iab <expr> tts strftime("%a %e, %b %Y")')
vim.cmd('iab <expr> fts strftime("%H:%M:%S %Z")')

