-- Using a global variable, so access as '_G.Config' or 'Config'
_G.Config = {}

-- Defining custom autocommand group and helper
local gr = vim.api.nvim_create_augroup('custom-config', {})
Config.newaucmd = function(event, opts)
  opts = opts or {}
  opts.group = gr
  vim.api.nvim_create_autocmd(event, opts)
end

-- Custom 'vim.pack.add()' helper. Plugin data to be passed as arg
-- to callback
Config.on_packchanged = function(plugin_name, kinds, callback, desc)
  local f = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if not (name == plugin_name and vim.tbl.contains(kinds, kind)) then
      return
    end
    if not ev.data.active then
      vim.cmd.packadd(plugin_name)
    end
    callback(ev.data)
  end
  Config.newaucmd('PackChanged', { pattern = '*', callback = f, desc = desc })
end

-- Load mini.nvim now to use mini.misc in custom loading helpers
vim.pack.add({ 'https://github.com/nvim-mini/mini.nvim' })

-- Loading helpers to organize configuration
-- now(): Executes immediately on startup
-- later(): Executes shortly after 'now()' (Lazy loading)
-- now_if_args(): Executes with 'now()' if nvim loaded with args ('nvim /path/to/file')
local misc = require('mini.misc')
Config.now = function(f)
  misc.safely('now', f)
end
Config.later = function(f)
  misc.safely('later', f)
end
Config.now_if_args = vim.fn.argc(-1) > 0 and Config.now or Config.later

-- Load 'lua/config/' modules
require('config.options')
require('config.autocmds')
require('config.mappings')

-- Enable EXPERIMENTAL UI2
-- Disabled whilst using *Noice*
-- Config.now(function()
--   require('vim._core.ui2').enable()
-- end)

-- Plugins List (Disable plugin by commenting it)
local plugins = {
  -- now() / early UI
  'sora', -- Only colorscheme on launch, rest later()
  'plenary', -- Dependency for many plugins, load early
  'devicons',
  'noice',
  'snacks',
  'mini-starter',
  'vyBufline',
  'vyStatusline',
  'which-key',

  -- now_if_args()
  'blink',
  'conform',
  'dropbar',
  'endwise-autotag',
  'exercism',
  'lemonLSP',
  'lspconfig',
  'mason',
  'mini-misc',
  'mini-pairs',
  'nvim-lint',
  'pretty-hover',
  'treesitter',
  'rendermarkdown',

  -- later() / lazy-loaded
  'cendre',
  'catppuccin',
  'flash',
  'friendly-snippets',
  -- 'gitsigns',
  'lazy-dev',
  'lume',
  'mini-extra', -- Load before mini.ai as dependent
  'mini-ai',
  'mini-animate',
  'mini-keymap',
  'mini-map',
  'mini-move',
  'mini-operators',
  'mini-splitjoin',
  'mini-surround',
  'thorn',
  'luna',
  'todocomments',
  'tokyonight',
  'trouble',
  'vyshade',
}

for _, name in ipairs(plugins) do
  local ok, err = pcall(require, 'plugins.' .. name)
  if not ok then
    vim.notify('Error loading plugins.' .. name .. ':\n' .. err, vim.log.levels.ERROR)
  end
end

-- Stop real-icons from loading in Neovide as lacking support
if not vim.g.neovide then
  local ok, err = pcall(require, 'plugins.real-icons')
  if not ok then
    vim.notify('Error loading Real-Icons: ' .. err, vim.log.levels.ERROR)
  end
end
