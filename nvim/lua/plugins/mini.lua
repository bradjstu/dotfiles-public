vim.pack.add { 'https://github.com/nvim-mini/mini.nvim' }
require('mini.ai').setup()
require('mini.surround').setup()
require('mini.extra').setup()
require('mini.statusline').setup()
require('mini.icons').setup()
require('mini.git').setup()
require('mini.diff').setup()

local half_screen = function()
  local height = math.floor(0.5 * vim.o.lines)
  local width = vim.o.columns

  local config = {
    anchor = 'NE',
    height = height,
    width = width,
    border = 'rounded',
    row = math.floor(0.5 * vim.o.lines),
    col = vim.o.columns,
  }
  return config
end
require('mini.pick').setup { window = { config = half_screen } }
