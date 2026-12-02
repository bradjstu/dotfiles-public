-- Save with leader
vim.keymap.set('n', '<leader>w', '<cmd>w<CR>', { desc = '[W]rite buffer' })
vim.keymap.set('n', '<leader>wa', '<cmd>wa<CR>', { desc = '[W]rite all buffers' })

-- Clear highlighting from search
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Exit terminal mode with Escape
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- New line from normal mode
vim.keymap.set('n', '<leader><cr>', 'i<cr><Esc>', { desc = 'New line from normal mode' })

-- Wincmd - <C-w> for window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Focus left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Focus right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Focus lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Focus upper window' })

-- Diagnostics
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Diagnostic [E]rrors' })

-- Lsp
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, { desc = '[R]e[n]ame' })
vim.keymap.set({ 'n', 'x' }, '<leader>ca', vim.lsp.buf.code_action, { desc = '[C]ode [A]ction' })
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = '[G]oto [D]efinition' })

-- Mini Pickers
vim.keymap.set('n', '<leader>sf', require('mini.pick').builtin.files, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>sd', require('mini.extra').pickers.diagnostic, { desc = '[S]earch [D]iagnostics' })
vim.keymap.set('n', '<leader>sg', require('mini.pick').builtin.grep_live, { desc = '[S]earch by live [G]rep' })
vim.keymap.set('n', '<leader>sG', require('mini.pick').builtin.grep, { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<leader>sh', require('mini.pick').builtin.help, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader><leader>', require('mini.pick').builtin.buffers, { desc = 'Find existing buffers' })

-- Lsp + Mini Picker
vim.keymap.set('n', 'gr', function()
  require('mini.extra').pickers.lsp { scope = 'references' }
end, { desc = 'Find existing buffers' })

-- Conform
vim.keymap.set('n', '<leader>f', require('conform').format, { desc = '[F]ormat buffer' })

-- Which
vim.keymap.set('n', '<leader>?', require('which-key').show, { desc = 'Show Keymaps' })
