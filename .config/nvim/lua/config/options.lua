-- Options are automatically loaded before lazy.nvim startup
-- Default options: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

-- System clipboard
vim.opt.clipboard = "unnamedplus"

-- Line wrapping
vim.opt.wrap = true

-- Spell checking
vim.opt.spell = true
vim.opt.spelllang = { "en_ca" }

-- Disable Snacks animations
vim.g.snacks_animate = false

-- Include MiniSnippets in completion
vim.g.lazyvim_mini_snippets_in_completion = true
