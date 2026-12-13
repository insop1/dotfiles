local pack = require("lib.pack")

vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/RRethy/nvim-treesitter-endwise",
})

pack.build("nvim-treesitter", "TSUpdate")
require("nvim-treesitter").install({
  "rust",
  "cpp",
  "cmake",
  "yaml",
  "c_sharp",
  "python",
  "toml",
  "json",
  "bash",
  "qmljs",
  "typescript",
  "tsx",
  "javascript",
  "lua",
  "css",
})

vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
