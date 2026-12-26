Config.later(function()
  local gh = require('config.functions').gh

  vim.pack.add({ gh('wtfox/luna.nvim') })
  require('luna').setup({
    transparent = false,
    plugins = {
      all = true,
    },
  })
end)
