Config.now_if_args(function()
  local gh = require('config.functions').gh

  vim.pack.add({ gh('meanderingprogrammer/render-markdown.nvim') })

  local render = require('render-markdown')

  render.setup({
    file_types = { 'markdown', 'md' },
    render_modes = { 'n', 'no', 'c', 't', 'i', 'ic' },
    code = {
      sign = false,
      border = 'thin',
      position = 'right',
      width = 'block',
      above = '▁',
      below = '▔',
      language_left = '█',
      language_right = '█',
      language_border = '▁',
      left_pad = 1,
      right_pad = 1,
    },
    heading = {
      backgrounds = {},
      sign = false,
      border = false,
      left_pad = 0,
      position = 'left',
      icons = {
        '█ ',
        '██ ',
        '███ ',
        '████ ',
        '█████ ',
        '██████ ',
      },
    },
  })
end)
