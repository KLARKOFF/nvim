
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
}

require('mason-lspconfig').setup({
  ensure_installed = servers,
})

local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config('*', {
  capabilities = capabilities,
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
