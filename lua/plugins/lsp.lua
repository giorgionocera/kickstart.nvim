-- LSP (Language Server Protocol): collega Neovim ai "language server",
-- programmi esterni che conoscono un linguaggio e forniscono errori,
-- vai-a-definizione, rinomina, completamenti.
--
-- Chi fa cosa:
--   mason                 scarica i programmi (server e formatter)
--   mason-tool-installer  tiene l'elenco di cosa Mason deve installare
--   nvim-lspconfig        ricetta di base di ogni server (comando, tipi di file)
--   mason-lspconfig       accende in Neovim i server installati da Mason
--
-- Stato: `:checkhealth vim.lsp` e `:Mason`.

return {
  { -- Fa conoscere a lua_ls le funzioni di Neovim, per scrivere questa config
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
      },
    },
  },

  {
    'neovim/nvim-lspconfig',
    dependencies = {
      { 'mason-org/mason.nvim', opts = {} },
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      -- Mostra in basso a destra cosa stanno facendo i server
      { 'j-hui/fidget.nvim', opts = {} },
      'saghen/blink.cmp',
    },
    config = function()
      -- Scorciatoie attive solo nei file a cui è collegato un server
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc, mode)
            mode = mode or 'n'
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end

          local telescope = require 'telescope.builtin'
          map('grn', vim.lsp.buf.rename, '[R]e[n]ame')
          map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })
          map('grr', telescope.lsp_references, '[G]oto [R]eferences')
          map('gri', telescope.lsp_implementations, '[G]oto [I]mplementation')
          map('grd', telescope.lsp_definitions, '[G]oto [D]efinition') -- per tornare indietro: <C-t>
          map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
          map('grt', telescope.lsp_type_definitions, '[G]oto [T]ype Definition')
          map('gO', telescope.lsp_document_symbols, 'Open Document Symbols')
          map('gW', telescope.lsp_dynamic_workspace_symbols, 'Open Workspace Symbols')

          local client = vim.lsp.get_client_by_id(event.data.client_id)

          -- Quando il cursore resta fermo su un nome, evidenzia le altre
          -- occorrenze nel file; quando si muove, toglie l'evidenziazione.
          if client and client:supports_method('textDocument/documentHighlight', event.buf) then
            local highlight_augroup = vim.api.nvim_create_augroup('lsp-highlight', { clear = false })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references,
            })

            vim.api.nvim_create_autocmd('LspDetach', {
              group = vim.api.nvim_create_augroup('lsp-detach', { clear = true }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds { group = 'lsp-highlight', buffer = event2.buf }
              end,
            })
          end

          -- Mostra/nasconde gli inlay hints (tipi e nomi dei parametri
          -- scritti in grigio dentro il codice), se il server li supporta
          if client and client:supports_method('textDocument/inlayHint', event.buf) then
            map('<leader>th', function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
            end, '[T]oggle Inlay [H]ints')
          end
        end,
      })

      -- Come vengono mostrati errori e avvisi. Vedi `:help vim.diagnostic.Opts`
      vim.diagnostic.config {
        severity_sort = true,
        float = { border = 'rounded', source = 'if_many' },
        underline = { severity = vim.diagnostic.severity.ERROR },
        signs = vim.g.have_nerd_font and {
          text = {
            [vim.diagnostic.severity.ERROR] = '󰅚 ',
            [vim.diagnostic.severity.WARN] = '󰀪 ',
            [vim.diagnostic.severity.INFO] = '󰋽 ',
            [vim.diagnostic.severity.HINT] = '󰌶 ',
          },
        } or {},
        virtual_text = { source = 'if_many', spacing = 2 },
      }

      -- TypeScript ha due language server, a seconda della versione
      -- installata nel progetto:
      --   TypeScript 7 o successivo -> `tsc` (il server è dentro il compilatore)
      --   versioni precedenti       -> `ts_ls` (si appoggia al vecchio tsserver)
      -- Questa funzione legge la versione in `node_modules/typescript` e
      -- dice se il progetto usa la 7 o successiva. Senza questa regola
      -- partirebbero entrambi e ogni errore comparirebbe due volte.
      local function uses_typescript_7(bufnr)
        local package_json = vim.fs.find('node_modules/typescript/package.json', {
          path = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)),
          upward = true,
        })[1]
        if not package_json then
          return false
        end
        local ok, package = pcall(vim.json.decode, table.concat(vim.fn.readfile(package_json), '\n'))
        local version = ok and vim.version.parse(package.version or '')
        return version ~= nil and version ~= false and version.major >= 7
      end

      -- Le regole di base di nvim-lspconfig per trovare la cartella del
      -- progetto: le riusiamo, aggiungendo solo il controllo della versione.
      local ts_ls_root_dir = vim.lsp.config.ts_ls.root_dir
      -- Per `tsc` teniamo l'intera ricetta: la ricerca della cartella e il
      -- comando di avvio condividono il percorso del `tsc` trovato, quindi
      -- devono provenire dalla stessa copia.
      local tsc_base = vim.lsp.config.tsc

      -- Language server da usare, con le impostazioni di ciascuno.
      -- Ogni voce parte dalla ricetta di base di nvim-lspconfig (comando,
      -- tipi di file) e aggiunge solo quello che scriviamo qui.
      -- Per aggiungere un server: una riga `nome = {},` in questa tabella.
      -- Elenco dei nomi disponibili: `:help lspconfig-all`.
      local servers = {
        dockerls = {}, -- Dockerfile
        gopls = {}, -- Go
        pyright = {}, -- Python
        yamlls = { -- YAML, con lo schema di docker-compose
          settings = {
            yaml = {
              schemas = {
                ['https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json'] = 'docker-compose*.yml',
              },
            },
          },
        },
        lua_ls = { -- Lua
          settings = {
            Lua = {
              completion = {
                callSnippet = 'Replace',
              },
            },
          },
        },
        ts_ls = { -- TypeScript e JavaScript, progetti fino a TypeScript 6
          root_dir = function(bufnr, on_dir)
            if not uses_typescript_7(bufnr) then
              ts_ls_root_dir(bufnr, on_dir)
            end
          end,
          -- Import automatici con l'alias del progetto (es. `@/`) quando
          -- esiste. Per `ts_ls` le preferenze vanno qui, non in `settings`.
          init_options = {
            preferences = {
              importModuleSpecifierPreference = 'non-relative',
            },
          },
          settings = {
            typescript = {
              inlayHints = {
                includeInlayParameterNameHints = 'all',
                includeInlayParameterNameHintsWhenArgumentMatchesName = false,
                includeInlayFunctionParameterTypeHints = true,
                includeInlayVariableTypeHints = true,
                includeInlayPropertyDeclarationTypeHints = true,
                includeInlayFunctionLikeReturnTypeHints = true,
                includeInlayEnumMemberValueHints = true,
              },
            },
            javascript = {
              inlayHints = {
                includeInlayParameterNameHints = 'all',
                includeInlayParameterNameHintsWhenArgumentMatchesName = false,
                includeInlayFunctionParameterTypeHints = true,
                includeInlayVariableTypeHints = true,
                includeInlayPropertyDeclarationTypeHints = true,
                includeInlayFunctionLikeReturnTypeHints = true,
                includeInlayEnumMemberValueHints = true,
              },
            },
          },
        },
      }

      -- Altri programmi che Mason deve installare: non sono language
      -- server, sono i formatter usati da conform (`lua/plugins/format.lua`).
      local tools = {
        'stylua', -- Lua
        'yamlfmt', -- YAML
        'goimports', -- Go
      }

      -- Dice a tutti i server quali funzioni in più sa gestire Neovim
      -- grazie a blink.cmp (per esempio gli snippet nei completamenti).
      vim.lsp.config('*', { capabilities = require('blink.cmp').get_lsp_capabilities() })

      -- Consegna a ogni server le sue impostazioni.
      for name, config in pairs(servers) do
        vim.lsp.config(name, config)
      end

      -- TypeScript e JavaScript, progetti con TypeScript 7 o successivo.
      -- Sta fuori dalla tabella `servers` perché non lo installa Mason:
      -- è il comando `tsc` che il progetto ha già in `node_modules`.
      -- Stesse preferenze di `ts_ls`, scritte con i nomi del server nuovo.
      vim.lsp.config('tsc', {
        root_dir = function(bufnr, on_dir)
          if uses_typescript_7(bufnr) then
            tsc_base.root_dir(bufnr, on_dir)
          end
        end,
        cmd = tsc_base.cmd,
        settings = {
          ['js/ts'] = {
            inlayHints = {
              parameterNames = { enabled = 'all', suppressWhenArgumentMatchesName = true },
            },
            preferences = {
              importModuleSpecifier = 'non-relative',
            },
          },
        },
      })
      vim.lsp.enable 'tsc'

      -- Mason installa server e tool elencati sopra, se mancano.
      local server_names = vim.tbl_keys(servers)
      require('mason-tool-installer').setup {
        ensure_installed = vim.list_extend(vim.deepcopy(server_names), tools),
      }

      -- Accende solo i server dichiarati qui sopra, non tutti quelli
      -- che Mason ha installato.
      require('mason-lspconfig').setup {
        ensure_installed = {}, -- le installazioni le gestisce mason-tool-installer
        automatic_enable = server_names,
      }
    end,
  },
}
