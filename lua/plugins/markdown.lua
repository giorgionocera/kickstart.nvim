-- Markdown: resa grafica nel buffer e gestione delle tabelle.

return {
  { -- Mostra titoli, elenchi, tabelle e blocchi di codice già impaginati
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    ft = { 'markdown' },
    opts = {},
  },

  { -- Tabelle: allineamento automatico e scorciatoie per righe e colonne
    'SCJangra/table-nvim',
    ft = 'markdown',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    opts = {
      mappings = {
        next = '<TAB>',
        prev = '<S-TAB>',
        insert_table = '<leader>tn',
        insert_row_up = '<leader>tk',
        insert_row_down = '<leader>tj',
        insert_column_left = '<leader>th',
        insert_column_right = '<leader>tl',
        move_row_up = '<leader>tK',
        move_row_down = '<leader>tJ',
        move_column_left = '<leader>tH',
        move_column_right = '<leader>tL',
      },
    },
  },
}
