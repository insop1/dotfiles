vim.pack.add({
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*")  },
})

require("blink.cmp").setup({
  keymap = {
    preset = "default",
    ["<Tab>"] = { "select_and_accept", "fallback" },
  },
  cmdline = {
    completion = { menu = { auto_show = true } },
  },
})
