-- Azioni automatiche: codice che Neovim esegue quando succede qualcosa.
-- Vedi `:help lua-guide-autocommands`.

-- Evidenzia per un attimo il testo appena copiato
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Controllo ortografico (italiano e inglese) solo sui file di testo
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('prose-spell', { clear = true }),
  pattern = { 'markdown', 'text', 'gitcommit' },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = { 'it', 'en_us' }
  end,
})
