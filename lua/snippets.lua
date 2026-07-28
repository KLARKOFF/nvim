local luasnip = require("luasnip")

local s = luasnip.snippet
local t = luasnip.text_node
local i = luasnip.insert_node
local rep = require("luasnip.extras").rep
local fmt = require("luasnip.extras.fmt").fmt

-- Сторонние сниппеты
require("luasnip.loaders.from_vscode").lazy_load()

-- Lua сниппеты
luasnip.add_snippets("lua", {
  s("fn", fmt("function({})\n\t{}\nend", { i(1), i(2) })),
  s("function", fmt("function({})\n\t{}\nend", { i(1), i(2) })),
})

-- LaTeX сниппеты
luasnip.add_snippets("tex", {
  s("beg", {
    t("\\begin{"), i(1), t("}"),
    t({ "", "\t" }), i(0),
    t({ "", "\\end{" }), rep(1), t("}"),
  }),
  s("image", {
    t("\\begin{figure}[h!]"),
    t({ "", "\t\\includegraphics[width=\\textwidth]{" }), i(0), t("}"),
    t({ "", "\t\\caption{}" }),
    t({ "", "\\end{figure}" }),
  }),
})
