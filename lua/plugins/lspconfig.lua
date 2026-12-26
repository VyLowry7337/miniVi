Config.now_if_args(function()
  vim.pack.add({ 'https://github.com/neovim/nvim-lspconfig' })

  local sev = vim.diagnostic.severity
  local signs = {
    Error = ' ',
    Warn = ' ',
    Hint = ' ',
    Info = ' ',
  }

  local active_servers = {
    -- 'emmylua_ls',
    'nushell',
    'shuck',
    'vtsls',
    'gopls',
    'lua_ls',
    'ty',
    'ruff',
    'shuck',
    'cssls',
    'roslyn-language-server',
    'clangd',
    'fish_lsp',
    'html',
    'jsonls',
    'tombi',
    'yamlls',
    'marksman',
    'ts_query_ls',
    'rust_analyzer',
  }

  vim.diagnostic.config({
    underline = false,
    update_in_insert = false,
    virtual_lines = false,
    virtual_text = {
      spacing = 4,
      source = 'if_many',
      prefix = ' ',
      current_line = true,
      severity = {
        min = vim.diagnostic.severity.ERROR,
        max = vim.diagnostic.severity.ERROR,
      },
    },
    severity_sort = true,
    signs = {
      priority = 9999,
      severity = { min = vim.diagnostic.severity.WARN },
      text = {
        [sev.ERROR] = signs.Error,
        [sev.WARN] = signs.Warn,
        [sev.HINT] = signs.Hint,
        [sev.INFO] = signs.Info,
      },
    },
  })

  for _, server in ipairs(active_servers) do
    vim.lsp.enable(server)
  end
end)
