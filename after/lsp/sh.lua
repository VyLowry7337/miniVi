-- Set up '.sh' and '.zsh' to use 'Shuck Server'

return {
  cmd = { 'shuck', 'server' },
  filetypes = { 'sh', 'bash', 'zsh', 'ksh' },
  root_markers = { '.shuck.toml', 'shuck.toml', '.git' },
}
