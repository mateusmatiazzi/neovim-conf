-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Color class, struct, interface, enum, delegate, and type-parameter names
-- using official JetBrains New UI Dark palette tones (#6FAFBD / #16BAAC)
local function set_jb_type_hl()
  if vim.g.colors_name ~= "jb" then
    return
  end

  local type_fg = { fg = "#6fafbd" }
  local iface_fg = { fg = "#16baac" }

  for _, group in ipairs({
    "@type",
    "@type.definition",
    "@constructor.c_sharp",
    "@lsp.type.class",
    "@lsp.type.struct",
    "@lsp.type.recordClass",
    "@lsp.type.recordStruct",
    "@lsp.type.enum",
    "@lsp.type.delegate",
    "@lsp.type.type",
  }) do
    vim.api.nvim_set_hl(0, group, type_fg)
  end

  for _, group in ipairs({
    "@lsp.type.interface",
    "@lsp.type.typeParameter",
  }) do
    vim.api.nvim_set_hl(0, group, iface_fg)
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("jb_type_highlights", { clear = true }),
  pattern = "jb",
  callback = set_jb_type_hl,
})
set_jb_type_hl()
