-- В vscode есть классные плагины "VSCode Neovim" и "Error Lens".
-- Эта настройка отключает предупреждения от второго, когда находишься в
-- Insert mode. Очевидно работает только в vscode
if vim.g.vscode then
  local vscode = require("vscode")

  vim.api.nvim_create_autocmd("InsertEnter", {
    callback = function()
      vscode.update_config("problems.visibility", false, "global")
    end,
  })

  vim.api.nvim_create_autocmd("InsertLeave", {
    callback = function()
      vscode.update_config("problems.visibility", true, "global")
    end,
  })
else
  -- ui2 это реворк "message+cmdline presentation layer (https://neovim.io/doc/user/lua/#ui2).
  -- Короче более хорошая командная строка.
  -- В плагине VSCode Neovim там своё окно, поэтому ui2 ломает его, а нам это не надо
  require('vim._core.ui2').enable({
    enable = true,
    msg = {
      targets = "cmd", -- 'cmd' или 'msg'
      timeout = 3000,  -- Время отображения
    },
  })
end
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

---------------------------
--- ОСТАЛЬНЫЕ НАСТРОЙКИ ---
---------------------------

-- Операционная система
-- Я использую Neovim на windows и на linux. Некоторые настройки нужны только на одной из машин.
-- Значения: "windows" или "linux".
OS = "windows"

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
