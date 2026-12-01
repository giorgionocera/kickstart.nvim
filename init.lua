-- Punto di ingresso della configurazione di Neovim.
-- Neovim esegue questo file all'avvio; qui si caricano, in ordine,
-- i file della cartella `lua/config/`. I plugin stanno in `lua/plugins/`,
-- un file per argomento, e li carica lazy.nvim (vedi `lua/config/lazy.lua`).

require 'config.options' -- opzioni dell'editor (e tasto leader)
require 'config.keymaps' -- scorciatoie generali
require 'config.autocmds' -- azioni automatiche
require 'config.lazy' -- gestore dei plugin
