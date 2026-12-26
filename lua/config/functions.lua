-- =============================================== --
--   Helper Functions for use in Configuration   --
-- =========================================== --
local M = {}

-- Mapping Helpers
-- ---------------

M.map = vim.keymap.set

M.nmap_leader = function(suffix, rhs, desc)
  vim.keymap.set('n', '<Leader>' .. suffix, rhs, { desc = desc })
end

M.vmap_leader = function(suffix, rhs, desc)
  vim.keymap.set('v', '<Leader>' .. suffix, rhs, { desc = desc })
end

M.xmap_leader = function(suffix, rhs, desc)
  vim.keymap.set('x', '<Leader>' .. suffix, rhs, { desc = desc })
end

M.nmap = function(lhs, rhs, desc)
  vim.keymap.set('n', lhs, rhs, { desc = desc })
end

M.imap = function(lhs, rhs, desc)
  vim.keymap.set('i', lhs, rhs, { desc = desc })
end

M.vmap = function(lhs, rhs, desc)
  vim.keymap.set('v', lhs, rhs, { desc = desc })
end

-- Highlight Groups
-- -----------------

-- Fetch data on given hl_name, nil if doesn't exist
function M.hl_info(hl_name)
  local hl_data = vim.api.nvim_get_hl(0, { name = hl_name, link = false })
  return not vim.tbl_isempty(hl_data) and hl_data or nil
end

-- Plugins
-- --------

-- GitHub addr helper
M.gh = function(x)
  return 'https://github.com/' .. x
end

-- Debugging Utils
-- ---------------

-- Pretty Print > GLOBAL tool for interactive debugging
function _G.pp(...)
  vim.notify(vim.iter({ ... }):map(vim.inspect):join(', '))
end

M.pp = _G.pp

return M
