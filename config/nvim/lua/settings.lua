vim.g.mapleader = ','

vim.opt.foldenable = true
vim.opt.history=700
vim.opt.autoread = true
vim.opt.timeoutlen = 500
vim.opt.number = true
vim.opt.ruler = true
vim.opt.list = true
vim.opt.listchars="tab:│ ,trail:-,extends:>,precedes:<,nbsp:+"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.showcmd = true
vim.opt.showmatch = true
vim.opt.mouse = 'a'
vim.opt.autowrite = true
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.fileformats="unix,dos,mac"
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.autoindent = true
vim.opt.laststatus = 2
vim.opt.secure = true
vim.opt.softtabstop = 2
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.syntax = 'on'
vim.opt.termguicolors = true
vim.opt.wildmenu = true
vim.opt.wrap = false
vim.opt.clipboard = 'unnamedplus'
vim.opt.colorcolumn='73'

local group = vim.api.nvim_create_augroup('settings', { clear = true })

-- Remove trailing spaces when writing file
vim.api.nvim_create_autocmd('BufWritePre', {
  group = group,
  callback = function()
    if not vim.bo.filetype:match('^markdown$') and vim.bo.filetype ~= 'diff' then
      vim.cmd([[keeppatterns %s/\s\+$//e]])
    end
  end,
})

vim.api.nvim_create_autocmd('BufRead', {
  group = group,
  pattern = '*.rs',
  command = 'setlocal tags=./rusty-tags.vi;/',
})

vim.api.nvim_create_autocmd('BufWritePost', {
  group = group,
  pattern = '*.rs',
  callback = function()
    vim.fn.jobstart({ 'rusty-tags', 'vi', '--quiet', '--start-dir=' .. vim.fn.expand('%:p:h') })
  end,
})
