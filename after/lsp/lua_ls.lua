-- Lua_LS

---@type vim.lsp.Config
return {
  on_attach = function(client, buf_id)
    client.server_capabilities.completionProvider.triggerCharacters = { '.', ':', '#', '(' }
  end,
  settings = {
    Lua = {
      diagnostics = { enable = true },
      runtime = { version = 'LuaJIT', path = vim.split(package.path, ';') },
      workspace = {
        library = {
          vim.fn.expand('$VIMRUNTIME/lua'),
          vim.fn.expand('$VIMRUNTIME/lua/vim/lsp'),
          vim.fn.stdpath('data') .. '/lazy/lazy.nvim/lua/lazy',
        },
        checkThirdParty = false,
        ignoreSubmodules = true,
        maxPreload = 100000,
        preloadFileSize = 10000,
      },
    },
  },
}
