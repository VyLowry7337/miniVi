Config.later(function()
  require('mini.pairs').setup({
    modes = { command = true },
    mappings = {
      [' '] = { action = 'open', pair = '  ', neigh_pattern = '[%(%[{][%)%]}]' },
      ['<'] = { action = 'open', pair = '<>' },
      ['>'] = { action = 'close', pair = '<>' },
    },
  })
end)
