local pack = {}
local builds = {}

vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name = ev.data.spec.name
    local kind = ev.data.kind
    local build = builds[name]

    if not build or kind ~= "update" then
      return
    end

    if type(build) == "function" then
      build(ev)
    else
      vim.cmd(build)
    end
  end
})

function pack.build(name, cmd)
  -- builds = { ["nvim-treesitter"] = "TSUpdate", ... }
  builds[name] = cmd
end

return pack
