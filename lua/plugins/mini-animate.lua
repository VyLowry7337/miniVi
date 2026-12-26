Config.later(function()
  if not vim.g.neovide then
    require('mini.animate').setup({
      cursor = { enable = false },
    })
  end
end)
