Config.now(function()
  vim.pack.add({ 'https://github.com/Aejkatappaja/sora' })
  require('sora').setup({
    transparent = true,
  })
  vim.cmd.colorscheme('sora')
end)
