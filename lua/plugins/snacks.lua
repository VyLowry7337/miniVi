Config.now(function()
  vim.pack.add({ 'https://github.com/folke/snacks.nvim' })
  local snacks = require('snacks')

  local function term_nav(dir)
    ---@param self snacks.terminal
    return function(self)
      return self:is_floating() and '<c-' .. dir .. '>'
        or vim.schedule(function()
          vim.cmd.wincmd(dir)
        end)
    end
  end

  local pad = { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' }

  local opts = {}

  local main_layout = {
    preset = function()
      return vim.o.columns >= 120 and 'telescope' or 'vertical'
    end,
  }

  local layouts = {
    ivy = {
      layout = {
        box = 'vertical',
        backdrop = false,
        row = -1,
        width = 0,
        height = 0.5,
        border = pad,
        title = '',
        title_pos = 'center',
        { win = 'input', height = 1, border = pad },
        {
          box = 'horizontal',
          { win = 'list', border = pad },
          { win = 'preview', title = '', width = 0.6, border = pad },
        },
      },
    },
    telescope = {
      reverse = false,
      layout = {
        box = 'horizontal',
        backdrop = false,
        height = 0.9,
        border = pad,
        {
          box = 'vertical',
          {
            win = 'input',
            height = 1,
            border = pad,
            title = '{title} {live} {flags}',
            title_pos = 'center',
          },
          { win = 'list', title = ' Results ', title_pos = 'center', border = pad },
        },
        {
          win = 'preview',
          title = '{preview:Preview}',
          width = 0.51,
          border = pad,
          title_pos = 'center',
        },
      },
    },
  }

  local sources = {
    files = {
      title = ' Files',
      hidden = true,
      ignored = false,
    },
    grep = {
      title = ' Grep',
      hidden = false,
      ignored = false,
      regex = false,
    },
    recent = { title = '󰋚 Recent' },
    buffers = { title = '󰈚 Buffers' },
    help = { title = '󰛵 Help' },
    lines = { title = '󰗈 Lines' },
    git_status = { title = ' Git Status' },
    git_branches = { title = ' Branches' },
    git_log = { title = ' Git Log' },
    qflist = { title = ' Quickfix' },
    projects = { title = ' Projects' },
    commands = { title = ' Commands' },
    keymaps = { title = '󰌌 Keymaps' },
    diagnostics = { title = ' Diagnostics' },
    lsp_references = { title = '󱤓 References' },
    lsp_definitions = { title = '󱤓 Definitions' },
    lsp_implementations = { title = '󱤓 Implementations' },
    lsp_type_definitions = { title = '󱤓 Type Definitions' },
    lsp_symbols = { title = '󱤓 Symbols' },
    lsp_workspace_symbols = { title = '󱤓 Workspace Symbols' },
    marks = { title = '󰃀 Marks' },
    registers = { title = ' Registers' },
    colorschemes = { title = ' Colorschemes' },
    highlights = { title = '󰸱 Highlights' },
    git_diff = { title = ' Git Diff' },
    git_stash = { title = '󰏗 Git Stash' },
    resume = { title = '󰁯 Resume' },
    undo = { title = '󰕌 Undo' },
    notifications = { title = '󰂚 Notifications' },
    pickers = { title = ' Pickers' },
    smart = { title = ' Smart Files' },
  }

  for _, source in pairs(sources) do
    source.layout = main_layout
  end

  sources.explorer = {
    prompt = ' ',
    -- prompt = "  ",
    hidden = true,
    ignored = true,
    filter = {
      filter = function(item, filter)
        if item.ignored and not filter:is_empty() then
          return false
        end
        return true
      end,
    },
    format = function(item, picker)
      local ret = Snacks.picker.format.file(item, picker)
      if not item.parent and item.dir then
        for i, entry in ipairs(ret) do
          if entry.virtual then
            ret[i][1] = Snacks.picker.util.align(' ', picker.opts.formatters.file.icon_width or 2)
            ret[i][2] = 'SnacksPickerRoot'
            break
          end
        end
      end
      return ret
    end,
    layout = {
      preview = 'main',
      layout = {
        backdrop = false,
        width = 25,
        min_width = 25,
        height = 0,
        position = 'right',
        border = 'none',
        box = 'vertical',
        { win = 'input', height = 1, border = 'none' },
        { win = 'list', border = 'none' },
      },
    },
    diagnostics = false,
    git_status = false,
    git_untracked = false,
    icons = {
      files = {
        enabled = true,
        dir = '󰉋 ',
        dir_open = '󰝰 ',
        file = '󰈔 ',
      },
      git = {
        enabled = true,
        staged = ' ',
        added = '󰍌 ',
        deleted = '󰚃 ',
        ignored = '󰮔 ',
        modified = '󰣕 ',
        renamed = '󰛿 ',
        unmerged = ' ',
        untracked = ' ',
        commit = '󰜘 ',
      },
      tree = {
        vertical = ' ', -- vertical = "│ ",
        middle = ' ', -- middle = "├╴",
        last = ' ', -- last = "└╴",
      },
    },
    win = {
      input = {
        wo = { winbar = '' },
        keys = {
          ['<Esc>'] = { 'focus_list', mode = { 'n', 'i' } },
        },
      },
      list = {
        wo = { number = false, relativenumber = false, winbar = '' },
        keys = {
          ['<C-n>'] = 'close',
          ['<c-t>'] = false,
        },
      },
    },
  }

  ---@class snacks.indent.Config
  opts.indent = {
    indent = {
      enabled = false,
      char = '│',
      only_scope = true,
      hl = {
        'SnacksIndent1',
      },
    },
    ---@class snacks.indent.animate: snacks.animate.Config
    animate = {
      enabled = true,
    },
    ---@class snacks.indent.Scope.Config: snacks.scope.Config
    scope = {
      enabled = true,
      hl = {
        'SnacksIndent1',
      },
    },
    chunk = {
      enabled = true,
      char = {
        corner_top = '╭',
        corner_bottom = '╰',
        horizontal = '─',
        vertical = '│',
        arrow = '─',
      },
      hl = {
        'SnacksIndent1',
      },
    },
    ---@param buf number
    ---@param win number
    filter = function(buf, win)
      return vim.g.snacks_indent ~= false and vim.b[buf].snacks_indent ~= false and vim.bo[buf].buftype == ''
    end,
  }

  ---@type snacks.Config
  snacks.setup({
    bigfile = { enabled = true },
    dashboard = { enabled = false },
    explorer = {
      enabled = true,
      replace_netrw = true,
    },
    indent = opts.indent,
    input = {
      enabled = true,
      win = {
        keys = {
          i_esc = { '<esc>', { 'cmp_close', 'cancel' }, mode = 'i', expr = true },
        },
      },
    },
    notifier = {
      enabled = true,
      style = 'compact',
      margin = { top = 0, right = 1, bottom = 0 },
      padding = true,
      icons = {
        error = ' ',
        warn = ' ',
        info = ' ',
        debug = ' ',
        trace = ' ',
      },
    },
    picker = {
      enabled = true,
      previwers = {
        diff = {
          style = 'fancy',
        },
      },
      win = {
        preview = {
          wo = { fillchars = 'eob: ', wrap = false, winbar = '' },
        },
        input = {
          keys = {
            ['<Esc>'] = { 'close', mode = { 'n', 'i' } },
          },
        },
      },
      sources = sources,
    },
    quickfile = { enabled = true },
    scope = {
      filter = function(buf)
        return vim.bo[buf].buftype == '' and vim.b[buf].snacks_scope ~= false and vim.g.snacks_scope ~= false
      end,
    },
    scroll = { enabled = false },
    statuscolumn = { enabled = false },
    toggle = { enabled = true },
    terminal = {
      enabled = true,
      auto_insert = true,
      auto_close = false,
      win = {
        keys = {
          nav_h = { '<C-h>', term_nav('h'), desc = 'Go to Left Window', expr = true, mode = 't' },
          nav_j = { '<C-j>', term_nav('j'), desc = 'Go to Lower Window', expr = true, mode = 't' },
          nav_k = { '<C-k>', term_nav('k'), desc = 'Go to Upper Window', expr = true, mode = 't' },
          nav_l = { '<C-l>', term_nav('l'), desc = 'Go to Right Window', expr = true, mode = 't' },
          hide_slash = { '<C-/>', 'hide', desc = 'Hide Terminal', mode = 't' },
          hide_underscore = { '<c-_>', 'hide', desc = 'which_key_ignore', mode = 't' },
        },
      },
    },
    words = { enabled = false },
    zen = { enabled = true },

    styles = {
      zen = {
        backdrop = { transparent = false, blend = 99 },
      },
      notification = {
        wo = { wrap = true },
      },
    },
  })

  snacks.toggle.diagnostics():map('<leader>ud')
  snacks.toggle.dim():map('<leader>uD')
  snacks.toggle.line_number():map('<leader>un')
  snacks.toggle.option('relativenumber', { name = 'Relative Numbers' }):map('<leader>uN')
  snacks.toggle.indent():map('<leader>ui')
  snacks.toggle.treesitter():map('<leader>ut')
  snacks.toggle.zen():map('<leader>uz')
  snacks.toggle.zoom():map('<leader>uZ')
  snacks.toggle.option('wrap', { name = 'Wrap' }):map('<leader>uw')
end)
