local cmp = require("cmp")
local luasnip = require("luasnip")

cmp.setup({
  snippet = {
    expand = function(args)
     luasnip.lsp_expand(args.body) -- сниппеты настраиваются в snippets.lua
    end,
  },

  -- Внешний вид окна
  window = {
    completion = cmp.config.window.bordered({
      border = "none",
      winhighlight = "Normal:Pmenu,FloatBorder:PmenuBorder,CursorLine:PmenuSel,Search:None",
      col_offset = 0,
      row_offset = 1,
    }),
    documentation = cmp.config.window.bordered({ border = "none" }),
  },

  -- Чуть чуть изменил маппинги под себя
  mapping = cmp.mapping.preset.insert({
    -- Tab либо выбирает подсказку, либо переключает плейсхолдер в сниппетах, либо fallback
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.confirm({ select = true })
      elseif luasnip.expand_or_locally_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),

    -- Shift + Tab переключает на предыдущий плейсхолдер в сниппетах
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),

    ["<C-Space>"] = cmp.mapping.complete(),
  }),

  view = { entries = "custom" },

  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "luasnip" },
  }, {
    { name = "buffer" },
    { name = "path" },
  }),
})

-- Настройки автодополнения для командной строки vim
cmp.setup.cmdline(":", {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = "path" },
  }, {
    { name = "cmdline" },
  }),
})
