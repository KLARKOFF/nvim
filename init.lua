require('vim._core.ui2').enable({
  enable = true,
  msg = {
    targets = "cmd", -- 'cmd' или 'msg'
    timeout = 3000,  -- Время отображения
  },
})
vim.loader.enable()
-- Глобальные переменные
require("globals")

-- Параметры Neovim 
require("options")

-- Команды и автособытия
require("commands")

-- Плагины. Настройки крупных плагинов находятся в их отдельных файлах.
require("plugins")

-- Горячие клавиши. Настройки сниппетов находятся в cmp-config.lua
require("mappings")

-- Цветовая схема
vim.cmd.colorscheme("carbonfox")
