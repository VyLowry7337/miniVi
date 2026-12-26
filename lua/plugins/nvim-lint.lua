Config.now_if_args(function()
  vim.pack.add({ 'https://github.com/mfussenegger/nvim-lint' })
  local lint = require('lint')
  local enabled_linters = {
    python = { 'ruff' },
    c = { 'cpplint' },
    html = { 'htmlhint' },
    css = { 'stylelint' },
    lua = { 'selene' },
    json = { 'jsonlint' },
    yaml = { 'yamllint' },
    toml = { 'tombi' },
    env = { 'dotenv-linter' },
    bash = { 'shellcheck' },
    zsh = { 'shellcheck' },
  }

  lint.linters_by_ft = enabled_linters
end)
