-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

---- BUFFER ----
-- leader + x for closing bufferline
map("n", "<leader>x", "<cmd>bdelete<cr>", { desc = "Close Buffer" })

-- jump buffers by order number
for i = 1, 9 do
  map("n", "<leader>" .. i, function()
    require("bufferline").go_to(i, true)
  end, { desc = "Go to Buffer " .. i })
end

-- easier tab cycle
map("n", "<Tab>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<S-Tab>", "<cmd>bprev<cr>", { desc = "Prev Buffer" })

--- Additional Keys ---
vim.keymap.set("n", "<leader>j", [[:%s/\<<C-r><C-w>\>/replace/g]], { desc = "Search and replace" })
vim.keymap.set("n", "<leader>k", function()
  local stack = vim.fn.synstack(vim.fn.line("."), vim.fn.col("."))
  local hl_id = stack[#stack] or vim.fn.synID(vim.fn.line("."), vim.fn.col("."), 1)
  local hl_name = vim.fn.synIDattr(vim.fn.synIDtrans(hl_id), "name")

  local config = vim.api.nvim_get_hl(0, { name = hl_name, link = false })

  if config.fg then
    local hex = string.format("#%06x", config.fg)
    print("Group: " .. hl_name .. " | Hex: " .. hex)
  else
    print("Could not detect color for: " .. hl_name)
  end
end, { desc = "Show hex color" })

--- RUN CODE ---
map("n", "<leader>r", function()
  vim.cmd("silent! w")

  local abs_path = vim.fn.expand("%:p")
  local output = vim.fn.expand("%:p:r") .. ".out"

  local lines = vim.api.nvim_buf_get_lines(0, 0, 20, false)
  local needs_sdl = false

  for _, line in ipairs(lines) do
    if line:find("SDL2/SDL.h") then
      needs_sdl = true
      break
    end
  end

  local sdl_flags = needs_sdl and "$(sdl2-config --cflags --libs)" or ""

  local cmd = string.format("g++ -g %s %s -o %s && %s", abs_path, sdl_flags, output, output)

  -- Use Snacks floating terminal
  Snacks.terminal.open(cmd, {
    win = {
      position = "float",
      border = "rounded",
      title = " C++ Runner ",
      title_pos = "center",
    },
  })
end, { desc = "Compile and Run C++" })

--- CMAKE ---
vim.keymap.set("n", "<leader>cg", "<cmd>CMakeGenerate<cr>", { desc = "CMake Generate" })
vim.keymap.set("n", "<leader>cb", "<cmd>CMakeBuild<cr>", { desc = "CMake Build" })
vim.keymap.set("n", "<leader>ct", "<cmd>CMakeRun<cr>", { desc = "CMake Run" })
vim.keymap.set("n", "<leader>cs", "<cmd>CMakeSelectBuildType<cr>", { desc = "CMake Select Build Type" })
vim.keymap.set("n", "<leader>ce", "<cmd>CMakeSelectBuildTarget<cr>", { desc = "Cmake Select Build Target" })
