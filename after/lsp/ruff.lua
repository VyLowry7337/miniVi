-- Ruff

return {
  on_attach = function(client, buf_id)
    Config.newaucmd('LspAttach', {
      desc = 'Disable Ruff Hover Capabilities',
      callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client == nil then
          return
        end
        if client.name == 'ruff' then
          client.server_capabilities.hoverProvider = false
        end
      end,
    })
  end,
}
