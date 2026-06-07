-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("i", "jj", "<Esc>", { desc = "Exit insert mode" })
vim.keymap.set("i", "hh", "*", { desc = "Insert *" })
vim.keymap.set("i", "kk", "&", { desc = "Insert &" })
vim.keymap.set("i", "--", "_", { desc = "Insert _" })
vim.keymap.set("i", ";;", "->", { desc = "Insert ->" })
vim.keymap.set("i", "jk", function()
  local col = vim.fn.col(".")
  local line = vim.fn.getline(".")
  local next_char = line:sub(col, col)
  if next_char:match("[%)%]%}%\"%']") then
    return "<Right>"
  end
  return ";;"
end, { expr = true, desc = "Jump out of bracket" })
