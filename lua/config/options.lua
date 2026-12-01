-- Opzioni dell'editor. Per sapere cosa fa un'opzione: `:help 'nome'`.

-- Il tasto leader è lo spazio. Va impostato prima di caricare i plugin,
-- altrimenti le loro scorciatoie userebbero il leader sbagliato.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Metti `true` se nel terminale usi un Nerd Font: abilita le icone.
vim.g.have_nerd_font = false

vim.o.number = true -- numeri di riga
vim.o.mouse = 'a' -- mouse attivo in tutte le modalità
vim.o.showmode = false -- la modalità è già nella barra di stato
vim.o.signcolumn = 'yes' -- colonna dei segni sempre visibile
vim.o.cursorline = true -- evidenzia la riga del cursore
vim.o.scrolloff = 10 -- righe sempre visibili sopra e sotto il cursore

-- Appunti condivisi con il sistema operativo. Impostato dopo l'avvio
-- perché può rallentarlo.
vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

-- A capo
vim.o.wrap = true -- le righe lunghe vanno a capo
vim.o.linebreak = true -- a capo sulle parole, non a metà
vim.o.breakindent = true -- le righe andate a capo mantengono il rientro

-- File
vim.o.undofile = true -- la cronologia di annullamento sopravvive alla chiusura
vim.o.backupcopy = 'yes' -- salva sovrascrivendo il file, senza sostituirlo
vim.o.confirm = true -- chiede conferma invece di fallire se ci sono modifiche non salvate

-- Ricerca: ignora maiuscole/minuscole, a meno che non scrivi una maiuscola
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.inccommand = 'split' -- anteprima dal vivo delle sostituzioni

-- Tempi
vim.o.updatetime = 250 -- ms di inattività prima degli eventi "cursore fermo"
vim.o.timeoutlen = 300 -- ms di attesa per completare una scorciatoia

-- Le nuove finestre si aprono a destra e in basso
vim.o.splitright = true
vim.o.splitbelow = true

-- Mostra alcuni spazi invisibili
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
