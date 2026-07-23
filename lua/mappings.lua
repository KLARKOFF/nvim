local map = vim.keymap.set

-- Сохраняет и обновляет текущий файл. Удобно использовать для настройки neovim вместо :restart
map("n", "<leader>s", ":update<CR> :source<CR>")
-- Встроенный файловый проводник
map("n", "-", ":Ex<CR>")
-- Открыть окно диагностики из LSP
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show LSP diagnostic" })
