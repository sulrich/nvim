local on_attach = require('keybindings').on_attach

return {
  "neovim/nvim-lspconfig",
  event = "BufWinEnter",
  dependencies = { 'saghen/blink.cmp' },
  -- using `opts` for defining servers and complementary config
  opts = {
    servers = {
      -- https://github.com/joyme123/thrift-ls 
      -- install this someplace stable (~/.local/bin)
      thriftls = {
        cmd = { "thriftls" },
        filetypes = { "thrift" },
      },
      gopls = {},
      -- https://github.com/rvben/rumdl
      -- markdown linter/formatter (install: `uv tool install rumdl`)
      --
      -- NOTE: rumdl advertises formatting, so nvim (0.11+) sets
      -- formatexpr=v:lua.vim.lsp.formatexpr() on markdown buffers, which makes
      -- `gq` ignore textwidth/formatoptions.  clearing it here (on_attach or an
      -- LspAttach autocmd) does NOT stick: rumdl registers its formatting
      -- capability dynamically after attach, and nvim's _set_defaults()
      -- (runtime/lua/vim/lsp.lua, called from handlers.lua client/registerCapability)
      -- re-sets formatexpr whenever it's empty.  the fix lives in
      -- ftplugin/markdown.lua (formatexpr = "1"), see the comment there.
      -- diagnose with: `:verbose set formatexpr?`
      rumdl = {
        cmd = { "rumdl", "server" },
        filetypes = { "markdown" },
        root_markers = { ".rumdl.toml", "rumdl.toml", "pyproject.toml", ".git" },
        on_attach = on_attach,
      },
      -- rumdl = {
      --   cmd = { "rumdl", "server" },
      --   filetypes = { "markdown" },
      --   root_markers = { ".rumdl.toml", "rumdl.toml", "pyproject.toml", ".git" },
      --   on_attach = on_attach,
      -- },
      ty = {
        on_attach = on_attach,

        settings = {
          cmd = { "ty", "server"},
          filetypes = { "python" },
          root_markers = { "ty.toml", "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
          -- ty = {
          --   -- using ruff's import organizer
          --   disableOrganizeImports = true,
          -- },
          python = {
            analysis = {
              -- ignore all files for analysis to exclusively use ruff for linting
              -- ignore = { '*' },
            },
          },
        },
      },
      -- basedpyright = {
      --   on_attach = on_attach,
      --   settings = {
      --     basedpyright = {
      --       -- using ruff's import organizer
      --       disableOrganizeImports = true,
      --     },
      --     python = {
      --       analysis = {
      --         -- ignore all files for analysis to exclusively use ruff for linting
      --         -- ignore = { '*' },
      --       },
      --     },
      --   },
      -- }, -- end: basedpyright
      ruff = {
        on_attach = on_attach,
        init_options = {
          settings = {
            -- any extra CLI arguments for `ruff` go here.
            args = {},
          }
        },
      },
      -- lua_ls = {},

    }, -- end: servers
  },

  config = function(_, opts)
    -- local lspconfig = vim.lsp.config()
    for server, config in pairs(opts.servers) do
      -- passing config.capabilities to blink.cmp merges with the capabilities in
      -- `opts[server].capabilities, if it's been defined
      config.capabilities = require('blink.cmp').get_lsp_capabilities(config.capabilities)
      vim.lsp.config(server, config)
      vim.lsp.enable(server)
    end
  end,
}
