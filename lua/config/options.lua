-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.opt.scrolloff = 5
vim.opt.incsearch = true
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.belloff = "all"

-- Fallback to Homebrew OpenJDK 21 for jdtls if JAVA_HOME is not set
if not vim.env.JAVA_HOME or vim.env.JAVA_HOME == "" then
  local jdk_home = "/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"
  if vim.uv.fs_stat(jdk_home) then
    vim.env.JAVA_HOME = jdk_home
    vim.env.PATH = jdk_home .. "/bin:" .. (vim.env.PATH or "")
  end
end
