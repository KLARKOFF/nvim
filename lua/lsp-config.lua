require('mason').setup()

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

for _, server in ipairs(servers) do
  vim.lsp.enable(server)
end

-- Golang
vim.lsp.config('gopls', {
  settings = {
    gopls = {
      analyses = { unusedparams = false },
      staticcheck = true,
    },
  },
})
