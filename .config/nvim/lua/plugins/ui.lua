vim.pack.add({
  { src = "https://github.com/lukas-reineke/indent-blankline.nvim" },
  { src = "https://github.com/nvim-mini/mini.tabline", branch = "main" },
})

require("ibl").setup({
    indent = { char = "│" },
    scope = { enabled = false },
})

require("mini.tabline").setup()
