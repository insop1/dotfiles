-- Return plugins for completions
local function plugin_names()
  return vim.tbl_map(function(p) return p.spec.name end, vim.pack.get())
end

-- Updating packs
vim.api.nvim_create_user_command("PackUpdate", function(opts)
  if #opts.fargs == 0 then
    vim.pack.update()
  else
    vim.pack.update(opts.fargs)
  end
end, { nargs = "*", complete = plugin_names })

-- Cleaning packs not loaded
vim.api.nvim_create_user_command("PackClean", function()
  local unused = vim.iter(vim.pack.get())
    :filter(function(p) return not p.active end)
    :map(function(p) return p.spec.name end)
    :totable()
 
  if #unused == 0 then
    vim.notify("nothing to clean")
    return
  end

  vim.pack.del(unused)
  vim.notify("removed: " .. table.concat(unused, ", "))
end)
