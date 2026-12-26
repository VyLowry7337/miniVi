Config.later(function()
  require('mini.keymap').setup()
  MiniKeymap.map_multistep('i', '<BS>', { 'minipairs_bs' })
end)
