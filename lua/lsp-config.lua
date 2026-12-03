
require('mason').setup({})

local servers = {
  'lua_ls',
  'pyright',
  'gopls',
  'clangd',
  'jdtls',
  'html',
  'cssls',
  'ts_ls',
  'texlab',
}

require('mason-lspconfig').setup({
  ensure_installed = servers,
})

local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config('*', {
  capabilities = capabilities,
})

-- Внешний вид
vim.diagnostic.config({
  -- Отображать текст ошибки прямо в строке
  virtual_text = {
    severity = nil,
    source = "if_many",
    prefix = "$ ", -- иконка перед текстом
    spacing = 4,   -- отступ
  },
  signs = true, -- иконки в колонке знаков
  -- Подчеркивать ошибочный код
  underline = true,
  -- Сортировать сообщения по приоритету
  severity_sort = true,
  -- Отключать всплывающее окно при наведении
  float = false,
})

-- Lua
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        -- Библиотеки самого Neovim
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME, },
      },
      telemetry = { enable = false },
    },
  },
})

-- Golang
vim.lsp.config('gopls', {
  settings = {
    gopls = {
      analyses = { unusedparams = false },
      staticcheck = true,

      completeUnimported = true,
    },
  },
})

-- C and C++
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--completion-style=detailed",
    "--function-arg-placeholders=false",
  },
})

for _, server in ipairs(servers) do
  vim.lsp.enable(server)
end
