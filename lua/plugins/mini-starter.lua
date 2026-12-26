Config.now(function()
  local starter = require('mini.starter')
  local padleft = function(str, n)
    return string.rep(' ', n) .. str
  end

  local longest_line = function(s)
    local lines = vim.fn.split(s, '\n')
    local lengths = vim.tbl_map(vim.fn.strdisplaywidth, lines)
    return math.max(unpack(lengths))
  end
  local greeting = function()
    local hour = tonumber(vim.fn.strftime('%H'))
    -- [04:00, 12:00) - morning, [12:00, 20:00) - day, [20:00, 04:00) - evening
    local part_id = math.floor((hour + 4) / 8) + 1
    local day_part = ({ 'evening', 'morning', 'afternoon', 'evening' })[part_id]
    local username = vim.loop.os_get_passwd()['username'] or 'USERNAME'
    return ('Good %s, %s'):format(day_part, username)
  end

  require('mini.starter').setup({
    items = {
      starter.sections.recent_files(5, true, false),
      {
        { name = 'files', action = 'lua Snacks.picker.files()', section = 'Actions' },
        { name = 'recent files', action = 'lua Snacks.picker.recent()', section = 'Actions' },
        {
          name = 'config',
          action = 'lua Snacks.picker.files({ cwd = vim.fn.stdpath("config") })',
          section = 'Actions',
        },
        { name = 'projects', action = 'lua Snacks.picker.projects()', section = 'Actions' },
        { name = 'update plugins', action = 'lua vim.pack.update()', section = 'Actions' },
        { name = 'colorschemes', action = 'lua Snacks.picker.colorschemes()', section = 'Actions' },
      },
    },
    autoopen = true,
    header = function()
      local banner = [[
                         █              █

        ████████████ ███ ████████ ███
        ██████████████ ████ ██████████ ████
        █████ ████ █████ ████ █████ █████ ████
        █████ ████ ████████ █████ ████████
        ]]
      local msg = greeting()
      local msg_pad = longest_line(banner) - msg:len()
      return banner .. padleft(msg, msg_pad)
    end,
  })
end)
