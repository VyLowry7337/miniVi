Config.now(function()
  vim.pack.add({ 'https://github.com/folke/which-key.nvim' })
  local wk = require('which-key')

  ---@class wk.Opts
  wk.setup({
    preset = 'helix',
    delay = 100,
    sort = { 'group', 'local', 'alphanum', 'order', 'mod' },
    win = {
      border = 'rounded',
      padding = { 1, 1 },
      title = true,
      title_pos = 'center',
      wo = {
        winblend = 0,
      },
    },
    layout = {
      spacing = 3,
    },
    icons = {
      mappings = true,
      breadcrumb = '>',
      separator = ' ',
      group = '+',
      colors = true,
      keys = {
        Up = '↑',
        Down = '↓',
        Left = '←',
        Right = '→',
        C = '⌃',
        M = '⌥',
        S = '⇧',
        CR = '↵',
        Esc = '⎋',
        BS = '⌫',
        Space = '󱁐',
        Tab = 'TAB',
      },
    },
  })

  wk.add({
    {
      '<leader>b',
      group = '+Buffer',
      icon = { icon = '󱪝 ', color = 'green' },
      expand = function()
        return require('which-key.extras').expand.buf()
      end,
    },
    {
      '<leader>c',
      group = '+Code',
      icon = { icon = ' ', color = 'green' },
    },
    {
      '<leader>E',
      group = '+Exercism',
      icon = { icon = ' ', color = 'green' },
    },
    {
      '<leader>f',
      group = '+Find',
      icon = { icon = '󰈞 ', color = 'green' },
    },
    {
      '<leader>fc',
      function()
        Snacks.picker.files({ cwd = vim.fn.stdpath('config') })
      end,
      group = 'Find Config',
      icon = { icon = ' ', color = 'green' },
    },
    {
      '<leader>fC',
      group = '+Config Bookmarks',
      icon = { icon = ' ', color = 'green' },
    },
    {
      '<leader>g',
      group = '+Git',
      icon = { icon = ' ', color = 'green' },
    },
    {
      '<leader>m',
      group = '+Map',
      icon = { icon = ' ', color = 'green' },
    },
    {
      '<leader>s',
      group = '+Snacks',
      icon = { icon = '󱥰 ', color = 'green' },
    },
    {
      '<leader>u',
      group = '+UI',
      icon = { icon = '󱨥 ', color = 'green' },
    },
    {
      '<leader>t',
      group = '+Todo',
      icon = { icon = ' ', color = 'green' },
    },
    {
      '<leader>w',
      group = '+Windows',
      proxy = '<c-w>',
      icon = { icon = ' ', color = 'green' },
      expand = function()
        return require('which-key.extras').expand.win()
      end,
    },
    {
      '<leader>T',
      group = '+Treesitter',
      icon = { icon = ' ', color = 'green' },
    },
    {
      '<leader>x',
      group = '+Trouble',
      icon = { icon = '󰔫 ', color = 'green' },
    },
    {
      '<c-w><space>',
      desc = 'Hydra Mode: Windows',
      function()
        require('which-key').show({ keys = '<c-w>', loop = true })
      end,
    },
  })
end)
