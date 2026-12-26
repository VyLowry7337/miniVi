Config.later(function()
  local gh = require('config.functions').gh
  vim.pack.add({ gh('catppuccin/nvim') })

  local opts = {}

  opts.no_underline = true
  opts.styles = {
    comments = { 'italic' },
    conditionals = { 'italic' },
    loops = { 'italic' },
    functions = {},
    keywords = { 'italic' },
    strings = { 'italic' },
    variables = {},
    numbers = {},
    booleans = { 'italic' },
    properties = {},
    types = { 'italic' },
    operators = {},
  }
  opts.auto_integrations = true

  require('catppuccin').setup(opts)
end)
