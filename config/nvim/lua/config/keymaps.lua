-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set({ "n", "v" }, "<leader>j", "<cmd>update<cr>", { desc = "Save file" })
vim.keymap.set("i", "jj", "<Esc><cmd>update<cr>", { desc = "Save + exit insert mode" })
