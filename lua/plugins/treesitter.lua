-- Treesitter: analizza la struttura del codice. Da qui arrivano i colori
-- della sintassi e l'indentazione. Ogni linguaggio ha bisogno del suo parser.

return {
  {
    'nvim-treesitter/nvim-treesitter',
    -- Ramo `main`: riscrittura del plugin, richiesta da Neovim 0.12.
    -- Il plugin installa solo i parser; evidenziazione e indentazione
    -- vanno accese da noi (vedi l'autocomando qui sotto).
    branch = 'main',
    lazy = false, -- il ramo `main` non supporta il caricamento pigro
    build = ':TSUpdate', -- aggiorna i parser quando si aggiorna il plugin
    config = function()
      -- Linguaggi di cui installare il parser. Per aggiungerne uno:
      -- mettilo in questo elenco, oppure usa `:TSInstall <nome>`.
      -- Richiede `tree-sitter-cli` (brew install tree-sitter-cli).
      require('nvim-treesitter').install {
        'astro',
        'bash',
        'c',
        'csv',
        'diff',
        'dockerfile',
        'git_config',
        'gitcommit',
        'gitignore',
        'go',
        'html',
        'ini',
        'javascript',
        'json',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'python',
        'query',
        'tsx',
        'typescript',
        'vim',
        'vimdoc',
        'xml',
        'yaml',
      }

      -- A ogni apertura di file: se esiste un parser per quel tipo di
      -- file, accende evidenziazione e indentazione basate su treesitter.
      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if lang and vim.treesitter.language.add(lang) then
            vim.treesitter.start(args.buf, lang)
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
