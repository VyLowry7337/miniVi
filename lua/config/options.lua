local o = vim.o
local g = vim.g
local opt = vim.opt

-- General
g.mapleader = ' '
g.maplocalleader = ','

o.mouse = 'a'
o.mousescroll = 'ver:1,hor:1'
o.switchbuf = 'usetab'
o.undofile = true

o.shada = "'100,<50,s10,:1000,/100,@100,h"

-- UI
o.breakindent = true
o.breakindentopt = 'list:-1'
o.cursorline = true
o.cursorlineopt = 'number'
o.linebreak = true
o.list = false
o.number = true
o.relativenumber = false
o.cmdheight = 0
o.pumborder = 'rounded'
o.pumheight = 10
o.pummaxwidth = 100
o.ruler = false
o.shortmess = 'CFOWaco'
o.showmode = false
o.signcolumn = 'yes'
o.splitbelow = true
o.splitkeep = 'screen'
o.splitright = true
o.winborder = 'rounded'
o.wrap = false

-- UI symbols
o.fillchars = 'eob: ,fold:>'

-- Folds
o.foldlevel = 10
o.foldmethod = 'indent'
o.foldnestmax = 10
o.foldtext = ''

-- Editing
o.autoindent = true
o.expandtab = true
o.formatoptions = 'qnl1j'
o.ignorecase = true
o.incsearch = true
o.infercase = true
o.shiftwidth = 2
o.smartcase = true
o.smartindent = true
o.spelloptions = 'camel'
o.tabstop = 2
o.virtualedit = 'block'
o.iskeyword = '@,48-57,_,192-255,-'
o.clipboard = 'unnamedplus'

-- Built-in completion
o.complete = '.,w,b,kspell'
o.completeopt = 'menuone,noselect,fuzzy,nosort'
o.completetimeout = 100

if g.neovide then
  -- vim.o.guifont = "Ellograph CF:h22:300:#e-subpixelantialias:#h-none"
  g.neovide_opacity = 0.65
  g.neovide_normal_opacity = 0.65
  g.neovide_window_blurred = true
  g.neovide_scroll_animation_length = 0.5
  g.neovide_scroll_animation_far_lines = 99999
  g.neovide_cursor_animate_command_line = true
  g.neovide_show_border = false
  g.neovide_hide_mouse_while_typing = true
  g.neovide_no_idle = true
  g.neovide_floating_corner_radius = 0.4
  g.neovide_pixel_geometry = 'RGBH'
  opt.linespace = 0
  opt.guicursor = {
    'n-v-c:block',
    'i-ci-ve:ver25',
    'r-cr:hor20',
    'o:hor50',
    'a:blinkwait500-blinkoff500-blinkon250-Cursor',
  }
  g.neovide_position_animation_length = 0.3
  g.neovide_cursor_animate_in_insert_mode = true
  g.neovide_cursor_smooth_blink = true
  g.neovide_cursor_antialiasing = false
  g.neovide_cursor_trail_size = 1.0
  g.neovide_cursor_animation_length = 0.150
  g.neovide_refresh_rate = 144
  g.neovide_padding_top = 0
  g.neovide_padding_bottom = 0
  g.neovide_padding_left = 20
  g.neovide_padding_right = 0
  g.neovide_pixel_geometry = 'RGBH'
  g.neovide_floating_shadow = false

  -- Function to change scale factor (Ctrl + - / =)
  local change_scale_factor = function(delta)
    g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
  end

  vim.keymap.set('n', '<C-=>', function()
    change_scale_factor(1.25)
  end)
  vim.keymap.set('n', '<C-->', function()
    change_scale_factor(1 / 1.25)
  end)
end
