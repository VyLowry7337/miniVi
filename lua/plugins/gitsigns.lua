Config.now_if_args(function()
  vim.pack.add({ 'https://github.com/lewis6991/gitsigns.nvim' })
  require('gitsigns').setup({
    signs = {
      add = { text = "┃" },
      change = { text = "┃" },
      delete = { text = "┃" },
      topdelete = { text = "┃" },
      changedelete = { text = "┃" },
      untracked = { text = "┃" },
    },
    current_line_blame = true,
    current_line_blame_formatter = " <author>  <author_time:%Y-%m-%d> 󰏪 <summary>",
    current_line_blame_opts = {
      virt_text = false,
      virt_text_pos = "eol",
      delay = 500,
      ignore_whitespace = true,
    },
  })
end)
