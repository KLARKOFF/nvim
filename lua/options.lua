local o = vim.opt

o.clipboard = "unnamedplus" -- Использовать стандартный буфер обмена Ctrl+C/Ctrl+V

-- Отступы при скролле
o.scrolloff = 6 -- Число строк
o.sidescrolloff = 8 -- Число столбцов

-- Табуляция
local tab_size = 2 -- Размер таба в пробелах
o.tabstop = tab_size
o.shiftwidth = tab_size
o.softtabstop = tab_size
o.expandtab = true -- Преобразовывать Tab в пробелы
o.smartindent = true -- Использовать умные автоотступы для новый строк
o.autoindent = true -- Сохранять отступ предыдущей строки
o.wrap = false -- Отключить автоперенос длинных строк

-- Вкладки
o.showtabline = 1 -- Показывать верхнюю панель вкладок (0 - никогда, 1 - если вкладок больше одной, 2 - всегда)
o.tabline = "" -- Кастомная строка вкладок

-- Поиск
o.ignorecase = true -- Игнорировать регистр ...
o.smartcase = true -- ... но регистр учитывается, если он используется в запросе
o.hlsearch = false -- Не подсвечивать все совпадения
o.incsearch = true -- Подсвечивать совпадения во время ввода
o.inccommand = "split" -- Предпросмотр автозамены

-- Разделение окон
o.splitbelow = true -- Открывать горизонтальные сплиты снизу
o.splitright = true -- Открывать вертикальные сплиты справа

-- Внешний вид
o.termguicolors = true -- Поддержка 24-битных RGB-цветов
o.showmatch = true -- Подсветка парных скобок
o.number = true	-- Нумерация строк
o.cursorline = true -- Подсвечивать строку под курсором
o.signcolumn = "yes" -- Показывать колонку знаков

-- Автодополнение
o.completeopt = "menuone,noinsert,noselect,fuzzy,nosort" -- Поведение меню автодополнения
o.pumheight = 10 -- Максимальная высота выпадающего меню
o.pumblend = 10 -- Прозрачность меню (от 0 до 100)
o.winblend = 0 --  Прозрачность плавающих окон (от 0 до 100)

-- Резервные копии и история
o.swapfile = false -- Не создавать .swp-файлы
o.backup = false -- Не создавать бэкап-файлы
o.undofile = true -- Включает сохранение истории отмен

-- Свёртка кусков кода
o.foldenable = true -- Включить фолдинг
o.foldmethod = "manual" -- Фолдить вручную
o.foldlevel = 99 -- Уровень вложености
o.foldcolumn = "0" -- Показывать колонку индикаторов сворачивания

-- При копировании текст на мгновение мигает
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  callback = function()
    vim.hl.on_yank()
  end,
})
