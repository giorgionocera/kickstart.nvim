-- Scorciatoie generali. Quelle legate a un plugin stanno nel file del
-- plugin. Per cercarle tutte: `<spazio>sk`.

-- Esc toglie l'evidenziazione dell'ultima ricerca
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostica (errori e avvisi)
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Open floating [E]rror window' })

-- Doppio Esc esce dalla modalità terminale
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Frecce disabilitate in modalità normale
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Ctrl+hjkl per spostarsi tra le finestre
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Ricerche veloci con Telescope
vim.keymap.set('n', '<leader>gs', function()
  require('telescope.builtin').git_status()
end, { desc = '[G]it [S]tatus' })

vim.keymap.set('n', '<leader>ld', function()
  require('telescope.builtin').lsp_definitions()
end, { desc = '[L]SP [D]efinitions' })

-- Markdown: grassetto e corsivo sul testo selezionato
vim.keymap.set('v', '<leader>b', 'c**<C-r>"**<ESC>', { desc = 'Markdown [B]old' })
vim.keymap.set('v', '<leader>i', 'c*<C-r>"*<ESC>', { desc = 'Markdown [I]talic' })
