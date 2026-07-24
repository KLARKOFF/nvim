local luasnip = require('luasnip')
local extras = require('luasnip.extras')

local s = luasnip.snippet
local t = luasnip.text_node
local i = luasnip.insert_node
local rep = extras.rep

-- Сторонние сниппеты
require("luasnip.loaders.from_vscode").lazy_load()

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
