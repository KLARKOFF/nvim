local languages = {
  "go", "c", "cpp", "typescript", "javascript", "java", "html",
  "css", "json", "bash", "markdown", "markdown_inline", "dockerfile",
  "http", "python", "matlab", "lua", "vim", "vimdoc", "latex",
  "query", "yaml", "sql", "regex", "tsx",
}

-- На windows нужно добавить переменную среды 'cc' со значением
-- компилятора. Или можно скачать zig: winget install zig.
vim.env.CC = "gcc"

-- Возможно плохо, что я так устанавливаю, хотя я не знаю как по другому.
require("nvim-treesitter").install(languages)

vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- Сворачивание кода
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldenable = false
