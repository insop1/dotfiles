return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      servers = {
        clangd = {
          cmd = {
            "clangd",
            "--query-driver=" .. vim.fn.expand("~")
              .. "/.platformio/packages/toolchain-xtensa*/bin/xtensa-*-elf-*",
          },
        },
        cssls = {},
        qmlls = {
          mason = false,
          cmd = {
            "/usr/lib/qt6/bin/qmlls",
            "-E"
          },
        },
        bashls = {},
      },
    },
  },
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        default_settings = {
          ["rust-analyzer"] = {
            check = {
              command = "check",
            },
          },
        },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      registries = {
        "github:mason-org/mason-registry",
        "github:crashdummyy/mason-registry", -- for roslyn
      },
    },
  },
  {
    "seblyng/roslyn.nvim",
  },
}
