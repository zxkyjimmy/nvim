-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Save without autoformatting.
vim.keymap.set("n", "<leader>cw", function()
  local autoformat = vim.b.autoformat
  vim.b.autoformat = false
  local ok, err = pcall(vim.cmd.write)
  vim.b.autoformat = autoformat
  if not ok then
    error(err)
  end
end, { desc = "Save without formatting" })
