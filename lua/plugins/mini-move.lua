Config.later(function()
  require('mini.move').setup({
    mappings = {
      -- Move visual selections
      left = '<S-h>',
      right = '<S-l>',
      up = '<S-k>',
      down = '<S-j>',
    },

    options = { reindent_linewise = true },
  })
end)
