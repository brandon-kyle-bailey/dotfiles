-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

-- Move half a screen and center vertically
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })

-- Exit insert mode
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- Generate and insert a random UUID after the cursor
vim.keymap.set("n", "<leader>cud", function()
  local uuid = vim.fn.system("uuidgen"):gsub("%s+", ""):lower()

  if vim.v.shell_error ~= 0 or uuid == "" then
    vim.notify("Failed to generate UUID", vim.log.levels.ERROR)
    return
  end

  local row, col = unpack(vim.api.nvim_win_get_cursor(0))

  vim.api.nvim_buf_set_text(0, row - 1, col + 1, row - 1, col + 1, { uuid })
end, { desc = "Generate and insert UUID after cursor" })

-- Copy buffer path to clipboard
local function copy_buffer_path(path_type)
  local path = vim.fn.expand(path_type)

  if path == "" then
    vim.notify("Buffer has no file path", vim.log.levels.WARN)
    return
  end

  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end

vim.keymap.set("n", "<leader>cp", function()
  copy_buffer_path("%")
end, { desc = "Copy relative file path" })

vim.keymap.set("n", "<leader>cP", function()
  copy_buffer_path("%:p")
end, { desc = "Copy absolute file path" })
