Config.later(function()
  vim.pack.add({ 'https://github.com/folke/trouble.nvim' })

  ---@class trouble.Config
  local opts = {
    auto_close = false,
    warn_no_results = true,
    open_no_results = true,
    modes = {
      symbols = {
        desc = 'document symbols',
        mode = 'lsp_document_symbols',
        focus = true,
        win = { position = 'right' },
        filter = {
          -- remove Package since luals uses it for control flow structures
          ['not'] = { ft = 'lua', kind = 'Package' },
          any = {
            -- all symbol kinds for help / markdown files
            ft = { 'help', 'markdown' },
            -- default set of symbol kinds
            kind = {
              'Class',
              'Constructor',
              'Enum',
              'Field',
              'Function',
              'Interface',
              'Method',
              'Module',
              'Namespace',
              'Package',
              'Property',
              'Struct',
              'Trait',
            },
          },
        },
      },
      diagnostics = {
        mode = 'diagnostics',
        focus = true,
        preview = {
          type = 'split',
          relative = 'win',
          position = 'right',
          size = 0.4,
        },
      },
      todo = {
        mode = 'todo',
        focus = true,
        preview = {
          type = 'split',
          relative = 'win',
          position = 'right',
          size = 0.4,
        },
      },
    },
  }

  require('trouble').setup(opts)
end)
