-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = { only_current_line = true },
  underline = true,
})

vim.opt.swapfile = false

-- Fix ghost spaces in status line
vim.opt.cmdheight = 0
vim.opt.laststatus = 3 -- global status line
vim.opt.ch = 0

-- disable mouse
vim.opt.mouse = ""

-- prevent terminal to push the status line
vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("FixTermGap", {
    clear = true,
  }),
  callback = function()
    vim.opt_local.cmdheight = 0
  end,
})

vim.lsp.log.set_level(vim.log.levels.WARN)

vim.filetype.add({
  extension = {
    slang = "slang",
    hlsl = "hlsl",
    frag = "glsl",
    comp = "glsl",
    vert = "glsl",
  },
})

if vim.fn.has("win32") == 1 then
  vim.opt.shell = "powershell"
end
