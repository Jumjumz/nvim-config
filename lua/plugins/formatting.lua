return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        clang_format = {
          -- This makes the 0 limit argument directly to the command
          -- args = { "-style={BasedOnStyle: Google, ColumnLimit: 0, IndentWidth: 4}", "-assume-filename=$FILENAME" },
        },
      },
    },
  },
}
