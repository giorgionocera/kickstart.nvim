-- Completamento automatico mentre scrivi, con blink.cmp.
-- Tasti (preset `default`, vedi `:help ins-completion`):
--   <c-y>          accetta il suggerimento
--   <c-n> / <c-p>  suggerimento successivo / precedente
--   <c-space>      apre il menu, o la documentazione se è già aperto
--   <c-e>          chiude il menu
--   <c-k>          mostra o nasconde la firma della funzione
--   <tab> / <s-tab>  campo successivo / precedente di uno snippet

return {
  {
    'saghen/blink.cmp',
    event = 'VimEnter',
    version = '1.*',
    dependencies = {
      { -- Motore degli snippet
        'L3MON4D3/LuaSnip',
        version = '2.*',
        -- Compila il supporto alle espressioni regolari negli snippet
        build = (function()
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),
        opts = {},
      },
      'folke/lazydev.nvim',
    },
    --- @module 'blink.cmp'
    --- @type blink.cmp.Config
    opts = {
      keymap = { preset = 'default' },

      appearance = {
        nerd_font_variant = 'mono',
      },

      completion = {
        -- La documentazione si apre a richiesta con <c-space>
        documentation = { auto_show = false, auto_show_delay_ms = 500 },
      },

      -- Da dove arrivano i suggerimenti
      sources = {
        default = { 'lsp', 'path', 'snippets', 'lazydev' },
        providers = {
          lazydev = { module = 'lazydev.integrations.blink', score_offset = 100 },
        },
      },

      snippets = { preset = 'luasnip' },

      -- Ricerca dei suggerimenti scritta in Lua (non serve compilare nulla)
      fuzzy = { implementation = 'lua' },

      -- Mostra la firma della funzione mentre ne scrivi gli argomenti
      signature = { enabled = true },
    },
  },
}
