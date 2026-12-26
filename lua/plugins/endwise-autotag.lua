Config.now_if_args(function()
  vim.pack.add({ 'https://github.com/RRethy/nvim-treesitter-endwise' })
  vim.pack.add({ 'https://github.com/windwp/nvim-ts-autotag' })

  local autotag = require('nvim-ts-autotag')
  autotag.setup()
end)
