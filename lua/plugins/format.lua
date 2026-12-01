-- Formattazione automatica al salvataggio, con conform.nvim.
-- I formatter sono programmi esterni: quelli di Mason sono elencati in
-- `lua/plugins/lsp.lua` (tabella `tools`). Stato: `:ConformInfo`.

return {
  {
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    keys = {
      {
        '<leader>f',
        function()
          require('conform').format { async = true, lsp_format = 'fallback' }
        end,
        mode = '',
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      notify_on_error = false,
      format_on_save = function(bufnr)
        -- Niente formattazione automatica per C e C++
        local disable_filetypes = { c = true, cpp = true }
        if disable_filetypes[vim.bo[bufnr].filetype] then
          return nil
        else
          return {
            timeout_ms = 500,
            -- Se non c'è un formatter, usa quello del language server
            lsp_format = 'fallback',
          }
        end
      end,
      -- Quale formatter usare per ogni tipo di file
      formatters_by_ft = {
        lua = { 'stylua' },
        javascript = { 'biome' },
        typescript = { 'biome' },
        javascriptreact = { 'biome' },
        typescriptreact = { 'biome' },
        json = { 'biome' },
        jsonc = { 'biome' },
        css = { 'biome' },
        html = { 'biome' },
        yaml = { 'yamlfmt' },
        go = { 'goimports', 'gofmt' },
      },
      formatters = {
        biome = {
          -- Biome solo nei progetti che hanno un `biome.json`
          condition = function(_, ctx)
            return vim.fs.find({ 'biome.json', 'biome.jsonc' }, {
              path = ctx.filename,
              upward = true,
            })[1]
          end,
        },
      },
    },
  },
}
