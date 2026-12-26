Config.now_if_args(function()
  local gh = require('config.functions').gh
  local lnmap = require('config.functions').nmap_leader

  vim.pack.add({ gh('2kabhishek/utils.nvim') })
  vim.pack.add({ gh('2kabhishek/exercism.nvim') })

  local config = {}

  config.exercism_workspace = '/Users/vy/Workspace/learningTools/exercism'
  config.default_language = 'python'
  config.add_default_keybindings = false
  config.max_recents = 30
  config.icons = {
    concept = ' ',
    practice = ' ',
  }

  require('exercism').setup(config)

  lnmap('Ea', '<cmd>Exercism languages<CR>', 'Exercism Languages')
  lnmap('El', '<cmd>Exercism list python<CR>', 'Exercism Python Exercises')
  lnmap('Et', '<cmd>Exercism test<CR>', 'Exercism Test Current Exercise')
  lnmap('Es', '<cmd>Exercism submit<CR>', 'Exercism Submit')
end)
