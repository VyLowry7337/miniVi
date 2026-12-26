Config.later(function()
  vim.pack.add({ 'https://github.com/folke/tokyonight.nvim' })

  local opts = {}

  opts.day_brightness = 0.3
  require('tokyonight').setup(opts)
end)
