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

-- Автособытия
require("autocommands")

-- Команды Neovim (например :ST) и Lua
require("commands")

-- Плагины. Настройки крупных плагинов находятся в их отдельных файлах.
require("plugins")

-- Горячие клавиши. Настройки сниппетов находятся в snippets.lua.
require("mappings")

-- Внешний вид
vim.cmd.colorscheme("carbonfox") -- Цветовая схема

local background_style = ""
local cursorline_style = "oled"
local statusline_style = "transparent"

local styles = {
  oled = { bg = "black" },
  transparent = { bg = "none", ctermbg = "none" },
}

if styles[background_style] then
    vim.api.nvim_set_hl(0, "Normal", styles[background_style])
    vim.api.nvim_set_hl(0, "NormalFloat", styles[background_style])
    vim.api.nvim_set_hl(0, "NormalNC", styles[background_style])
    vim.api.nvim_set_hl(0, "MsgArea", styles[background_style])
end

if styles[cursorline_style] then
    vim.api.nvim_set_hl(0, "CursorLine", styles[cursorline_style])
end

if styles[statusline_style] then
    vim.api.nvim_set_hl(0, "StatusLine", styles[statusline_style])
    vim.api.nvim_set_hl(0, "StatusLineNC", styles[statusline_style])
end
