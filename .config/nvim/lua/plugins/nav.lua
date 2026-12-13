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
