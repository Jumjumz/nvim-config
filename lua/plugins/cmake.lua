return {
  {
    "Civitasv/cmake-tools.nvim",
    event = "VeryLazy",
    opts = {
      cmake_build_directory = "out/build/${build-type}",
      cmake_generate_options = { "-G", "Visual Studio 17 2022", "-A", "x64" },
      cmake_terminal_opts = {
        type = "float",
        relative = "editor",
        border = "rounded",
      },
      cmake_variant_link_terminal = false,
      cmake_soft_link_compile_commands = true,
      cmake_compile_commands_from_lsp = true,
    },
  },
}
