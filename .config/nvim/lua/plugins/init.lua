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
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true,
            ignored = true,
            layout = {
              layout = {
                width = 35
              }
            }
          },
        },
      },
    },
  },
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        preset = "default",
        ["<CR>"] = {},  -- unbind enter from accepting
        ["<Tab>"] = { "select_and_accept", "fallback" },  -- use tab to accept instead
      },
      completion = {
        ghost_text = { enabled = false },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      registries = {
        "github:mason-org/mason-registry",
        "github:crashdummyy/mason-registry",
      },
    },
  },
  {
    "seblyng/roslyn.nvim",
  },
  {
    "nvim-treesitter/nvim-treesitter",
    dependencies = { "RRethy/nvim-treesitter-endwise" },
    opts = {
      endwise = { enable = true },
    },
  },
}
