vim.pack.add { { src = 'https://github.com/folke/which-key.nvim' } }
require('which-key').setup {
  -- Document existing key chains
  spec = {
    { '<leader>s', group = '[S]earch', icon = '󰍉' },
    { '<leader>c', group = '[C]ode', icon = ' ' },
  },
}
