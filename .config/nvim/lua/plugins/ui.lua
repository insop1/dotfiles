vim.pack.add({ "https://github.com/lukas-reineke/indent-blankline.nvim" })
vim.pack.add({ "https://github.com/nvim-mini/mini.tabline" })

require("ibl").setup({
    indent = { char = "│" },
    scope = { enabled = false },
})

require("mini.tabline").setup()
