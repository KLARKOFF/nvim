local languages = {
  "go", "c", "cpp", "typescript", "javascript", "java", "html",
  "css", "json", "bash", "markdown", "markdown_inline", "dockerfile",
  "http", "python", "matlab", "lua", "vim", "vimdoc", "latex",
}

-- На windows нужно добавить переменную среды 'cc' со значением
-- компилятора. Или можно скачать zig: winget install zig.
--require("nvim-treesitter.install").compilers = { "gcc" }

-- Возможно плохо, что я так устанавливаю, хотя я не знаю как по другому.
require("nvim-treesitter").install(languages)

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldenable = false