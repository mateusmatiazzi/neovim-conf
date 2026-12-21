-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Harmonize LSP inlay hints and floating panels with the darker ZenNotes-style background
local function set_custom_hl()
  vim.api.nvim_set_hl(0, "LspInlayHint", { fg = "#8c9196", bg = "#262528" })
  vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#c9d0d3", bg = "#141315" })
  vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#323135", bg = "#141315" })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("custom_darcula_hl", { clear = true }),
  callback = set_custom_hl,
})
set_custom_hl()
