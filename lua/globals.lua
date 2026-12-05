local g = vim.g

g.mapleader = " "
g.maplocalleader = ","

vim.cmd([[language en_US.UTF-8]]) -- Использовать английский как главный язык

-- Используется для некоторых настроек в других файлах
_OS = vim.uv.os_uname().sysname

------------------------------------------------------
-- Отключаем загрузку некоторых ненужных плагинов --
------------------------------------------------------

-- Встроенный проводник
if not vim.g.vscode then
  --g.loaded_netrw = 1
  --g.loaded_netrwPlugin = 1
end

-- Добавляет команду :TOhtml, которая преобразовывает код в html документ
g.loaded_2html_plugin = 1

-- Встроенный туториал :Tutor
g.loaded_tutor = 1

-- Позволяет читать и редактировать файлы .gz, .bz2, .xz
g.loaded_gzip = 1

-- Позволяет открывать и редактировать файлы в .tar и .tar.gz
g.loaded_tar = 1
g.loaded_tarPlugin = 1

-- Позволяет открывать и редактировать файлы в .zip (А также .epub и .docx)
-- g.loaded_zip = 1
-- g.loaded_zipPlugin = 1

-- Просто устаревшие плагины, лень объяснять что они делают
g.loaded_vimball = 1
g.loaded_vimballPlugin = 1
g.loaded_getscript = 1
g.loaded_getscriptPlugin = 1
