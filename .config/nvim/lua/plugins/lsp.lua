vim.pack.add({
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/seblyng/roslyn.nvim"},
  { src = "https://github.com/mason-org/mason.nvim" },
})

-- Keep this at the top before roslyn
require("mason").setup({
  PATH = "append",
  registries = {
    "github:mason-org/mason-registry",
    "github:crashdummyy/mason-registry",
  },
})

require("roslyn").setup()

vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--query-driver=" .. vim.fn.expand("~")
      .. "/.platformio/packages/toolchain-xtensa*/bin/xtensa-*-elf-*",
  },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
})

vim.lsp.config("qmlls", {
  cmd = { "/usr/lib/qt6/bin/qmlls", "-E" },
})

vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = { command = "check" }
    },
  },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { library = { vim.env.VIMRUNTIME } },
    },
  },
})

vim.lsp.enable({
  "clangd",
  "rust_analyzer",
  "lua_ls",
  "pyright",
  "taplo",
  "jsonls",
  "cssls",
  "bashls",
  "qmlls",
})

-- For LSP gotos
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local fzf = require("fzf-lua")
    local map = function(lhs, rhs)
      vim.keymap.set("n", lhs, rhs, { buffer = ev.buf })
    end
    map("gd", fzf.lsp_definitions)
    map("gD", fzf.lsp_declarations)
    map("gy", fzf.lsp_typedefs)
    map("grr", fzf.lsp_references)
    map("gri", fzf.lsp_implementations)
  end
})
