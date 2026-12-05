local map = vim.keymap.set

-- Сохраняет и обновляет текущий файл. Удобно использовать для настройки neovim вместо :restart
map("n", "<leader>s", ":update<CR> :source<CR>")

-- Проводник
if vim.g.loaded_netrw == 1 then
  -- Проводнит oil.nvim
  map("n", "-", "<CMD>Oil<CR>", { desc = "Open Oil" })
else
  -- Встроенный проводник Netrw
  map("n", "-", ":Ex<CR>", {desc = "Open Netrw"})
end

-- Открыть окно диагностики из LSP
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show LSP diagnostic" })

-- Открыть подсказку сигнатуры функции
map("n", "<leader>s", vim.lsp.buf.signature_help, { desc = "Signature Help" })

-- Переключение между сплитами через Ctrl + стрелочки
vim.keymap.set("n", "<C-Left>", "<C-w>h")
vim.keymap.set("n", "<C-Down>", "<C-w>j")
vim.keymap.set("n", "<C-Up>", "<C-w>k")
vim.keymap.set("n", "<C-Right>", "<C-w>l")

-- То же самое но для терминала
vim.keymap.set("t", "<C-Left>", "<C-\\><C-n><C-w>h")
vim.keymap.set("t", "<C-Down>", "<C-\\><C-n><C-w>j")
vim.keymap.set("t", "<C-Up>", "<C-\\><C-n><C-w>k")
vim.keymap.set("t", "<C-Right>", "<C-\\><C-n><C-w>l")
