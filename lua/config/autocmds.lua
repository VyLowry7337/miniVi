-- Open Trouble on QF Entry
Config.newaucmd('QuickFixCmdPost', {
  callback = function()
    vim.cmd([[Trouble qflist open]])
  end,
})

-- Resize splits on window resize
Config.newaucmd({ 'VimResized' }, {
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd('tabdo wincmd =')
    vim.cmd('tabnext' .. current_tab)
  end,
})

-- Change status and bufline transparent, all themes
Config.newaucmd('Colorscheme', {
  pattern = '*',
  desc = 'Keep UI elements consistent on theme change',
  callback = function()
    local colors = { fg = 'none', bg = 'none' }
    vim.api.nvim_set_hl(0, 'StatusLine', colors)
    vim.api.nvim_set_hl(0, 'StatusLineNC', colors)
    vim.api.nvim_set_hl(0, 'TabLine', colors)
    vim.api.nvim_set_hl(0, 'TabLineFill', colors)
    vim.api.nvim_set_hl(0, 'TabLineSel', colors)
    vim.api.nvim_set_hl(0, 'WhichKeyIcon', { fg = '#8DC29D', bg = 'none', underline = false })
    vim.api.nvim_set_hl(0, 'DropBarIconUISeparator', { link = 'CursorLineNr' })
  end,
})

-- Disable autocommenting newlines
Config.newaucmd('FileType', {
  pattern = '*',
  desc = 'Prevent comment continuation',
  callback = function()
    vim.opt.formatoptions = vim.opt.formatoptions - { 'c', 'r', 'o' }
  end,
})

-- Yank Highlight
Config.newaucmd('TextYankPost', {
  callback = function()
    (vim.hl or vim.highlight).on_yank()
  end,
})

-- Close specific floats with a single 'q'
Config.newaucmd('FileType', {
  desc = 'Define floats to close with single "q"',
  pattern = {
    'gitcommit',
    'gitrebase',
    'dap-float',
    'gitconfig',
    'help',
    'mininotify-history',
    'startuptime',
    'qf',
    'lspinfo',
    'man',
    'checkhealth',
    'tsplayground',
    'empty',
    'noice',
    'grug-far',
    'grug-far-history',
    'grug-far-help',
  },
  command = [[
    nnoremap <buffer><silent> q :close<CR>
    set nobuflisted
  ]],
})

local progress = vim.defaulttable()
Config.newaucmd('LspProgress', {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local value = ev.data.params.value
    if not client or type(value) ~= 'table' then
      return
    end
    local p = progress[client.id]

    for i = 1, #p + 1 do
      if i == #p + 1 or p[i].token == ev.data.params.token then
        p[i] = {
          token = ev.data.params.token,
          msg = ('[%3d%%] %s%s'):format(
            value.kind == 'end' and 100 or value.percentage or 100,
            value.title or '',
            value.message and (' **%s**'):format(value.message) or ''
          ),
          done = value.kind == 'end',
        }
        break
      end
    end

    local msg = {}
    progress[client.id] = vim.tbl_filter(function(v)
      return table.insert(msg, v.msg) or not v.done
    end, p)

    -- local spinner = { '⠋', '⠙', '⠹', '⠸', '⠼', '⠴', '⠦', '⠧', '⠇', '⠏' }
    local spinner = { '◜', '◠', '◝', '◞', '◡', '◟' }
    vim.notify(table.concat(msg, '\n'), 'info', {
      id = 'lsp_progress',
      title = client.name,
      opts = function(notif)
        notif.icon = #progress[client.id] == 0 and ' '
          or spinner[math.floor(vim.uv.hrtime() / (1e6 * 120)) % #spinner + 1]
      end,
    })
  end,
})
