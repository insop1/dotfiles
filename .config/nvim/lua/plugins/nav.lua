vim.pack.add({ "https://github.com/stevearc/oil.nvim" })

require("oil").setup({
  view_options = { show_hidden = true },
  delete_to_trash = true,
  keymaps = {
    ["h"] = "actions.parent",
    ["l"] = "actions.select",
  },
})
vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>")
