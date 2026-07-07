return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        virtual_text = false,
      },
      servers = {
        clangd = {
          capabilities = {
            offsetEncoding = { "utf-16" },
          },
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
          },
        },
        slangd = {
          cmd = { "/home/jumjumz/tools/slang/bin/slangd" },
          filetypes = { "slang" },
          mason = false,
        },
      },
    },
  },
}
