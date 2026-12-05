vim.pack.add({
-- Подсветка текста
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },

  -- Подсветка цветов (типо #fff, #ee00ee )
  "https://github.com/brenoprata10/nvim-highlight-colors",

  -- Цветовые палитры
  "https://github.com/EdenEast/nightfox.nvim",
  "https://github.com/miikanissi/modus-themes.nvim",

  -- LSP
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/mason-org/mason.nvim" },
  { src = "https://github.com/mason-org/mason-lspconfig.nvim" },

  -- CMP
  { src = "https://github.com/hrsh7th/nvim-cmp" },
  { src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
  { src = "https://github.com/hrsh7th/cmp-cmdline" }, -- Для командной строки Neovim
  { src = "https://github.com/hrsh7th/cmp-buffer" },
  { src = "https://github.com/hrsh7th/cmp-path" },

  -- Сниппеты
  { src = "https://github.com/L3MON4D3/LuaSnip" },
  { src = "https://github.com/rafamadriz/friendly-snippets" },
  { src = "https://github.com/saadparwaiz1/cmp_luasnip" },

  -- Крутой плагин для работы с LaTeX
  { src = "https://github.com/lervag/vimtex" },

  -- Файловый менеджер
  { src = "https://github.com/stevearc/oil.nvim" },
})

-- Подстветка цветов
require("nvim-highlight-colors").setup({
  render = "background",
})

-- Подсветка кода 
require("treesitter")

-- Настройка языковых серверов
require("lsp-config")

require("snippets")

-- Настройка автодополнений
require("cmp-config")

-- Проводник
if vim.g.loaded_netrw == 1 then
  require("oil").setup({
    columns = {
      "icon",
      --"size",
    },
    view_options = {
    show_hidden = true,
    },
  })
end
