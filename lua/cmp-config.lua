local cmp = require('cmp')
local luasnip = require('luasnip')
local extras = require('luasnip.extras')

-------------------------
-- Настройка сниппетов --
-------------------------

local s = luasnip.snippet
local t = luasnip.text_node
local i = luasnip.insert_node
local rep = extras.rep

luasnip.add_snippets('tex', {
  s('beg', {
    t('\\begin{'), i(1), t('}'),
    t({ '', '\t' }), i(0),
    t({ '', '\\end{' }), rep(1), t('}'),
  }),
})

luasnip.add_snippets('tex', {
  s('image', {
    t('\\begin{figure}[h!]'),
    t({ '', '\\includegraphics[width=\\textwidth]{' }), i(0), t('}'),
    t({ '', '\\caption{}' }),
    t({ '', '\\end{figure}' }),
  }),
})

-------------------
-- Настройка cmp --
-------------------

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },

  window = {
    completion = cmp.config.window.bordered({
      border = 'none',
      winhighlight = 'Normal:Pmenu,FloatBorder:PmenyBorder,CursorLine:PmenuSel,Search:None',
      col_offset = 0,
      row_offset = 1,
    }),
    documentation = cmp.config.window.bordered({ border = 'none' }),
  },

  mapping = cmp.mapping.preset.insert({
    ['<Tab>'] = cmp.mapping.confirm({ select = true }),
    ['<C-Space>'] = cmp.mapping.complete(),
  }),

  view = { entries = 'custom' },

  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
    { name = 'path' },
  }),
})

cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = 'path' },
  }, {
    { name = 'cmdline' },
  }),
})
