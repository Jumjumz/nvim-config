return {
  {
    "Civitasv/cmake-tools.nvim",
    event = "VeryLazy",
    opts = {
      cmake_build_directory = "build",
      cmake_generate_options = { "-D", "CMAKE_EXPORT_COMPILE_COMMANDS=1" },
      cmake_terminal_opts = {
        type = "float",
        relative = "editor",
        border = "rounded",
      },
      cmake_variant_link_terminal = false,
    },
  },
}
