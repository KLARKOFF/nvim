local create_cmd = vim.api.nvim_create_user_command

-- Установка, удаление и обновление плагинов
create_cmd("PackAdd", function(opts)
  vim.pack.add({opts.fargs})
end, {
  nargs = "+",
  desc = "Add plugins"
})

create_cmd("PackDelete", function(opts)
  vim.pack.del({opts.fargs})
end, {
  nargs = "+",
  desc = "Delete plugins"
})

create_cmd("PackUpdate", function()
    vim.pack.update()
end, {
  nargs = 0,
  desc = "Update plugins"
})

create_cmd("PackList", function()
  local path = vim.fn.stdpath("data") .. "/site/pack/core/opt"
  local handle = vim.uv.fs_scandir(path)

  if not handle then
    vim.notify("Couldn't find any installed plugins", vim.log.levels.WARN)
    return
  end

  local plist = {}
  while true do
    local name, type_ = vim.uv.fs_scandir_next(handle)
    if not name then break end

    if type_ == "directory" then
      table.insert(plist, name)
    end
  end

  print("Installed packages (" .. #plist .. "):")
  for _, name in ipairs(plist) do
    print(name)
  end
end, {
  nargs = 0,
  desc = "List all installed plugins"
})

-- Переключить цветовую схему
create_cmd("SwitchColorscheme", function()
  if vim.g.colors_name == Dark_colorscheme then
    vim.cmd.colorscheme(Light_colorscheme)
  else
    vim.cmd.colorscheme(Dark_colorscheme)
  end
end, {})

-- Создать терминал снизу
create_cmd("ST", function()
  vim.cmd(":split")
  vim.cmd(":terminal")
  vim.cmd(":resize 12")
end, {})
