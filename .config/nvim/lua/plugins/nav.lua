vim.pack.add({
  { src = "https://github.com/stevearc/oil.nvim" },
  { src = "https://github.com/ibhagwan/fzf-lua" },
})

require("oil").setup({
  view_options = { show_hidden = true },
  delete_to_trash = true,
  keymaps = {
    ["h"] = "actions.parent",
    ["l"] = "actions.select",
  },
})
vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>")

local fzf = require("fzf-lua")
fzf.setup({
  defaults = {
    file_icons = false,
    git_icons = false,
  },
  files = { hidden = true },
})

fzf.register_ui_select()

vim.keymap.set("n", "<leader>ff", fzf.files)
vim.keymap.set("n", "<leader>/", fzf.live_grep)
vim.keymap.set("n", "<leader>fb", fzf.buffers)
vim.keymap.set("n", "<leader>fr", fzf.oldfiles)
vim.keymap.set("n", "<leader>fh", fzf.helptags)

vim.keymap.set("n", "<leader>fc", function()
    fzf.files({ cwd = vim.fn.stdpath("config") })
end)
vim.keymap.set("n", "<leader>fp", function()
  local projects_root = vim.fn.expand("~/Projects/Code")
  fzf.fzf_exec(
    "fd --type d --max-depth 1 --base-directory " .. projects_root,
  {
    prompt = "Projects> ",
    actions = {
      ["default"] = function(selected)
        local dir = projects_root .. "/" .. selected[1]
        vim.cmd.cd(dir)
        vim.cmd.edit(dir)
      end,
    },
  })
end)
