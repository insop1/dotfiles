local nvim_config = vim.fn.stdpath("config")
local lua_files = nvim_config .. "/lua/"

local function require_dir(dir)
  local files = {}
  for name, type in vim.fs.dir(lua_files .. dir) do
    if type == "file" and name:match("%.lua$") then
      table.insert(files, (name:gsub("%.lua$", "")))
    end
  end
  table.sort(files)
  for _, name in ipairs(files) do
    require(dir .. "." .. name)
  end
end

require_dir("config")
require_dir("plugins")
