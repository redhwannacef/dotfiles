-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

-- In mono repo when changing to a package the root changes too. This keeps it al the git root always.
-- vim.g.root_spec = { { ".git", "lua" }, "lsp", "cwd" }

vim.env.ESLINT_USE_FLAT_CONFIG = "false"
vim.opt.relativenumber = false
