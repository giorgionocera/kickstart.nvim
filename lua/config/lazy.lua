-- lazy.nvim è il gestore dei plugin: scarica quelli elencati in
-- `lua/plugins/*.lua` e li carica. Comandi utili:
--   :Lazy          stato dei plugin
--   :Lazy update   aggiorna (poi fai commit di `lazy-lock.json`)
--   :Lazy restore  riporta i plugin alle versioni di `lazy-lock.json`

-- Se lazy.nvim non c'è ancora (prima installazione), lo scarica.
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  -- Carica ogni file della cartella `lua/plugins/`
  { import = 'plugins' },
}, {
  -- Nessun plugin usa luarocks: disattivato, così `:checkhealth lazy`
  -- non segnala la sua assenza come errore.
  rocks = { enabled = false },
  ui = {
    -- Senza Nerd Font, icone fatte di caratteri normali
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})
