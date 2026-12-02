vim.pack.add { { src = 'https://github.com/saghen/blink.lib' } }
vim.pack.add { { src = 'https://github.com/saghen/blink.cmp' } }
local cmp = require 'blink.cmp'
cmp.build():wait(60000)
cmp.setup {
  keymap = {
    preset = 'none',
    ['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
    ['<CR>'] = { 'accept', 'fallback' },
    ['<C-y>'] = { 'accept', 'fallback' },

    ['<S-Tab>'] = { 'select_prev', 'fallback' },
    ['<Tab>'] = { 'select_next', 'fallback' },
    ['<Up>'] = { 'select_prev', 'fallback' },
    ['<Down>'] = { 'select_next', 'fallback' },
    ['<C-p>'] = { 'select_prev', 'fallback_to_mappings' },
    ['<C-n>'] = { 'select_next', 'fallback_to_mappings' },
  },
}
