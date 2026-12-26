Config.now(function()
  vim.pack.add({ 'https://github.com/VyLowry7337/vyStatusline.nvim' })
  local stl = require('vyStatusline')
  stl.setup({
    order = {
      'filetype',
      'git_branch',
      -- 'git_diff',
      'spacer',
      'lsp_progress',
      'diagnostics',
      'spacer',
      'lsp',
      'cwd',
    },
  })
end)
