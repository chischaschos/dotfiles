require('nvim-treesitter').install({
  'css', 'go', 'html', 'http', 'javascript', 'json', 'lua', 'markdown',
  'python', 'ruby', 'rust', 'scala', 'typescript', 'vim', 'vimdoc', 'yaml',
})

vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    if pcall(vim.treesitter.start, args.buf) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
