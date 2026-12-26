Config.now_if_args(function()
  vim.pack.add({
    'https://github.com/saghen/blink.lib',
    'https://github.com/saghen/blink.cmp',
  })
  -- Build cmp / pairs libraries *Requires Rust*
  local cmp = require('blink.cmp')

  cmp.build():pwait()

  -- Completion configuration
  cmp.setup({
    keymap = {
      preset = 'super-tab',
      ['`'] = { 'show', 'show_documentation', 'hide_documentation' },
      ['<C-b>'] = { 'scroll_documentation_up' },
      ['<C-f>'] = { 'scroll_documentation_down' },
      ['<C-x>'] = { 'hide', 'fallback' },
      ['<C-e>'] = false,
      ['<CR>'] = false,
      ['<C-k>'] = false,
      ['<C-Space>'] = false,
    },

    cmdline = { enabled = true },

    sources = {
      default = { 'lazydev', 'snippets', 'lsp', 'buffer', 'path' },
      providers = {
        lazydev = {
          name = 'LazyDev',
          module = 'lazydev.integrations.blink',
          score_offset = 100,
        },
      },
    },

    signature = {
      enabled = true,
      window = { show_documentation = false, treesitter_highlighting = true, border = 'rounded' },
      trigger = { enabled = false, show_on_trigger_character = false, show_on_insert_on_trigger_character = false }, -- Don't show unless triggered
    },

    completion = {
      ghost_text = { enabled = false },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
        window = { border = 'rounded' },
        draw = function(opts)
          if opts.item and opts.item.documentation and opts.item.documentation.value then
            local out = require('pretty_hover.parser').parse(opts.item.documentation.value)
            opts.item.documentation.value = out:string()
          end
          opts.default_implementation(opts)
        end,
      },

      list = {
        selection = {
          auto_insert = false,
          preselect = function(ctx)
            return not require('blink-cmp').snippet_active({ direction = 1 })
          end,
        },
      },

      menu = {
        draw = {
          padding = 1,
          columns = {
            { 'label' },
            { 'kind_icon' },
            { 'kind' },
          },
          treesitter = { 'lsp' },
        },
        scrollbar = false,
        border = 'rounded',
      },
    },

    appearance = {
      nerd_font_variant = 'normal',
      kind_icons = {
        Namespace = '󰌗 ',
        Text = '󰉿 ',
        Method = '󰆧 ',
        Function = '󰆧 ',
        Constructor = ' ',
        Field = '󰜢 ',
        Variable = '󰀫 ',
        Class = '󰠱 ',
        Interface = ' ',
        Module = ' ',
        Property = '󰜢 ',
        Unit = '󰑭 ',
        Value = '󰎠 ',
        Enum = ' ',
        Keyword = '󰌋 ',
        Snippet = ' ',
        Color = '󱓻 ',
        File = '󰈚 ',
        Reference = '󰈇 ',
        Folder = '󰉋 ',
        EnumMember = ' ',
        Constant = '󰏿 ',
        Struct = '󰙅 ',
        Event = ' ',
        Operator = '󰆕 ',
        TypeParameter = '󰊄 ',
        Table = ' ',
        Object = '󰅩 ',
        Tag = ' ',
        Array = '[] ',
        Boolean = ' ',
        Number = ' ',
        Null = '󰟢 ',
        String = '󰉿 ',
        Calendar = ' ',
        Watch = '󰥔 ',
        Package = ' ',
      },
    },
  })

  -- Autopairs configuration
  -- pairs.setup({
  --   highlights = {
  --     enabled = true,
  --     cmdline = false,
  --
  --     matchparen = {
  --       enabled = true,
  --       cmdline = false,
  --     },
  --   },
  --   mappings = {
  --     enabled = true,
  --     cmdline = true,
  --     pairs = {},
  --     wrap = {
  --       ['<C-b>'] = nil,
  --       ['<C-S-b>'] = nil,
  --     },
  --   },
  -- })
end)
