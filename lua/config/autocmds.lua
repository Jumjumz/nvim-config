-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("WinEnter", {
  callback = function()
    if vim.api.nvim_win_get_config(0).relative ~= "" then
      vim.wo.wrap = true
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt_local.formatoptions:remove({ "r", "o" })
  end,
})

vim.api.nvim_create_autocmd("LspTokenUpdate", {
  callback = function(args)
    local token = args.data.token

    if token.modifiers.fileScope then
      vim.lsp.semantic_tokens.highlight_token(
        token,
        args.buf,
        args.data.client_id,
        "@lsp.typemod.class.fileScope.cpp",
        { priority = 200 }
      )
    end

    if token.modifiers.defaultLibrary and not token.modifiers.fileScope then
      vim.lsp.semantic_tokens.highlight_token(token, args.buf, args.data.client_id, "@type.builtin", { priority = 100 })
    end
  end,
})
