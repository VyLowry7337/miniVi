Config.now_if_args(function()
  vim.pack.add({ 'https://github.com/mason-org/mason.nvim' })
  require('mason').setup({
    ui = {
      icons = {
        package_pending = ' ',
        package_installed = ' ',
        package_uninstalled = ' ',
      },
    },
  })
end)
