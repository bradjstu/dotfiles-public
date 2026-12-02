vim.pack.add { { src = 'https://github.com/neovim/nvim-lspconfig' } }

-- Let lua_ls know about neovim runtime
vim.lsp.config('lua_ls', {
  workspace = {
    library = {
      vim.api.nvim_get_runtime_file('lua/lspconfig', false)[1],
    },
  },
})

vim.lsp.enable 'lua_ls'
vim.lsp.enable 'rust_analyzer'
