Config.later(function()
  require('mini.surround').setup({
    mappings = {
      add = ';;',
      delete = ';d',
      replace = ';r',
      find = '',
      find_left = '',
      highlight = '',
    },
  })
end)
