vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    local set_hl = vim.api.nvim_set_hl

    set_hl(0, "String", { italic = true })
  end,
})
