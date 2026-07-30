-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- In mono repo when changing to a package the root changes too. This keeps it al the git root always.
-- vim.g.root_spec = { { ".git", "lua" }, "lsp", "cwd" }

vim.env.ESLINT_USE_FLAT_CONFIG = "false"
