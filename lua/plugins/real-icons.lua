Config.now(function()
  vim.pack.add({ 'https://github.com/Mirsmog/real-icons.nvim' })
  require('real-icons').setup({
    pack = 'flow_deep',
    packs = {
      flow_deep = {
        type = 'vscode',
        path = '/Users/vy/Workspace/toolsApps/neovimTools/flowIcons',
        theme = 'flow-deep',
      },
    },
    integrations = {
      snacks_picker = true,
    },
  })
end)
