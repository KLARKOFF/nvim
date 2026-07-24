local create_autocmd = vim.api.nvim_create_autocmd

-- При копировании текст на мгновение мигает
create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  callback = function()
    vim.hl.on_yank()
  end,
})
