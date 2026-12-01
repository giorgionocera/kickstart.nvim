-- Piccoli aiuti per scrivere e modificare il testo.

return {
  -- Riconosce da solo se il file usa tab o spazi, e quanti
  'NMAC427/guess-indent.nvim',

  { -- Chiude automaticamente parentesi e virgolette
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    config = function()
      require('nvim-autopairs').setup {}
    end,
  },

  -- Sceglie il tipo di commento giusto in base al punto del file (es. JSX)
  { 'folke/ts-comments.nvim', event = 'VeryLazy', opts = {} },

  -- Evidenzia TODO, NOTE, FIXME nei commenti
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

  { -- Raccolta di piccoli moduli indipendenti: qui ne usiamo tre
    'echasnovski/mini.nvim',
    config = function()
      -- Oggetti di testo più ricchi. Esempi:
      --  va)  seleziona attorno alle parentesi
      --  ci'  cambia dentro gli apici
      require('mini.ai').setup { n_lines = 500 }

      -- Aggiunge, toglie e sostituisce ciò che circonda un testo. Esempi:
      --  saiw)  circonda la parola con parentesi
      --  sd'    toglie gli apici
      --  sr)'   sostituisce le parentesi con apici
      require('mini.surround').setup()

      -- Barra di stato
      local statusline = require 'mini.statusline'
      statusline.setup { use_icons = vim.g.have_nerd_font }

      -- Posizione del cursore come RIGA:COLONNA; nei file di testo
      -- mostra anche il numero di parole
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        local ft = vim.bo.filetype
        if ft == 'markdown' or ft == 'text' then
          return vim.fn.wordcount().words .. ' words %2l:%-2v'
        end

        return '%2l:%-2v'
      end
    end,
  },
}
