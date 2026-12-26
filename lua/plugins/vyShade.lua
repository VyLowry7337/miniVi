Config.later(function()
  local gh = require('config.functions').gh
  vim.pack.add({ gh('VyLowry7337/vyShade') })

  require('vyshade').setup({
    mode = 'virtual',
    virt_text = ' ',
    highlight = {
      hex = true,
      lspvars = true,
    },
  })
end)
