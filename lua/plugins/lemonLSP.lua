Config.now_if_args(function()
  vim.pack.add({ 'https://github.com/VyLowry7337/lemon.nvim' })
  local lemon = require('lemon')
  lemon.setup({
    scope = {
      biscuit = { enabled = true, visible_mode = 'hover' },
    },
    inlay_hint = {
      enabled = false,
      param_icon = true,
      hide_in_insert = false,
      type_icon = true,
      type_text = true,
      fn_icon = true,
      fn_return_text = false,
      generic_text = true,
      object_threshold = 3,
    },

    signature_help = { auto = false },
    hover = {
      border = 'rounded',
      scroll_indicator = false,
      show_filetype = false,
      show_server = false,
      show_symbol = true,
      show_kind_prefix = true,
      footer = { enabled = false },
    },
    diagnostic = {
      border = 'rounded',
      scroll_indicator = false,
      show_filetype = false,
      show_server = false,
      show_symbol = false,
      hide_diagnostic = true,
      footer = {
        enabled = false,
      },
    },
    diagnostic_list = {
      layout = 'split',
      height = 10,
      border = 'single',
      max_height = 0.4,
      max_width = 0.8,
      pad_right = 4,
      scroll_indicator = false,
      close_events = {},
      close_key = 'q',
      confirm_key = '<CR>',
      scope = 'workspace',
      scope_toggle_key = 's',
      show_server = true,
      show_filetype = true,
      hide_diagnostic = false,
      footer = { enabled = true, show_desc = true },
    },
    code_action = {
      border = 'rounded',
      footer = {
        enabled = false,
      },
    },
  })
end)
