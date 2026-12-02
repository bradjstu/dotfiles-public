local languages = {
  'bash',
  'c',
  'diff',
  'html',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'query',
  'vim',
  'vimdoc',
  'rust',
}

vim.pack.add { { src = 'https://github.com/nvim-treesitter/nvim-treesitter' } }
require('nvim-treesitter').install { languages }
-- Treesitter features for installed languages must be enabled manually
vim.api.nvim_create_autocmd('FileType', {
  pattern = languages,
  callback = function()
    -- Enable native Neovim treesitter highlighting
    vim.treesitter.start()

    -- Configure code folding
    vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo.foldmethod = 'expr'
    vim.wo.foldlevel = 99

    -- Enable treesitter-based indentation
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
