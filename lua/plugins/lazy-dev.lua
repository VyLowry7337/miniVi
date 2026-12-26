Config.later(function()
  local gh = require('config.functions').gh
  vim.pack.add({ gh('folke/lazydev.nvim') })
  require('lazydev').setup({
    library = {
      { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
      { path = 'snacks.nvim', words = { 'Snacks' } },
      {
        path = '/Users/vy/Workspace/toolsApps/wowApiDocs/Annotations',
        words = { 'LibStub', 'AceLibrary' },
        override = function(env)
          env.settings.Lua.runtime.version = 'Lua 5.1'
          env.settings.Lua.diagnostics.globals = {
            'LibStub',
            'AceGUI',
            'AceConfig',
            'AceConfigDialog',
            'CreateFrame',
            'UnitName',
          }
        end,
      },
    },
  })
end)
