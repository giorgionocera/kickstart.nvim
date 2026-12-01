-- Aspetto: tema dei colori e pannello delle scorciatoie.

return {
  { -- Tema dei colori. Altri temi installati: `:Telescope colorscheme`
    'folke/tokyonight.nvim',
    priority = 1000, -- va caricato prima di tutti gli altri plugin
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('tokyonight').setup {
        styles = {
          comments = { italic = false }, -- commenti non in corsivo
        },
      }
      vim.cmd.colorscheme 'tokyonight-night'
    end,
  },

  { -- Mostra le scorciatoie disponibili mentre ne digiti una
    'folke/which-key.nvim',
    event = 'VimEnter',
    opts = {
      delay = 0, -- ms tra il tasto premuto e l'apertura del pannello
      icons = {
        mappings = vim.g.have_nerd_font,
        -- Senza Nerd Font, i tasti sono scritti per esteso
        keys = vim.g.have_nerd_font and {} or {
          Up = '<Up> ',
          Down = '<Down> ',
          Left = '<Left> ',
          Right = '<Right> ',
          C = '<C-…> ',
          M = '<M-…> ',
          D = '<D-…> ',
          S = '<S-…> ',
          CR = '<CR> ',
          Esc = '<Esc> ',
          ScrollWheelDown = '<ScrollWheelDown> ',
          ScrollWheelUp = '<ScrollWheelUp> ',
          NL = '<NL> ',
          BS = '<BS> ',
          Space = '<Space> ',
          Tab = '<Tab> ',
          F1 = '<F1>',
          F2 = '<F2>',
          F3 = '<F3>',
          F4 = '<F4>',
          F5 = '<F5>',
          F6 = '<F6>',
          F7 = '<F7>',
          F8 = '<F8>',
          F9 = '<F9>',
          F10 = '<F10>',
          F11 = '<F11>',
          F12 = '<F12>',
        },
      },

      -- Nomi dei gruppi di scorciatoie
      spec = {
        { '<leader>s', group = '[S]earch' },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
      },
    },
  },
}
