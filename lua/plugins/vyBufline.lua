Config.now(function()
  vim.pack.add({ 'https://github.com/VyLowry7337/vyBufline.nvim' })
  local bufline = require('vyBufline')
  bufline.setup({
    align = 'center',
    icons = true,
    separator = '',
  })
end)
