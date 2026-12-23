-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
  pattern = "*.text.erb",
  callback = function()
    vim.b.autoformat = false
  end,
})

-- Slidev decks: prettier and markdownlint put a blank line between a slide's
-- `---` and its front matter, and Slidev then renders the settings as text.
vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
  pattern = "slides.md",
  callback = function()
    vim.b.autoformat = false
  end,
})
