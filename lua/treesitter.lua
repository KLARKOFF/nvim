local languages = {
  "go", "c", "cpp", "typescript", "javascript", "java", "html",
  "css", "json", "bash", "markdown", "markdown_inline", "dockerfile",
  "http", "python", "matlab", "lua", "vim", "vimdoc",
}

-- На windows нужно добавить переменную среды 'cc' со значением
-- компилятора. Поэтому я не знаю, работает ли эта команда, ведь она мне не помогла =)
require("nvim-treesitter.install").compilers = { "gcc" }

-- Возможно плохо, что я так устанавливаю, хотя я не знаю как по другому.
require("nvim-treesitter").install(languages)

vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldmethod = 'expr'
