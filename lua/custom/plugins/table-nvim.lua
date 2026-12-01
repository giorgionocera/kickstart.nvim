return {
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
}
