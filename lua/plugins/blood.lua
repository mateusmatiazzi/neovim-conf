return {
  {
    "anomalyco/blood",
    init = function(plugin)
      -- Add `editors/nvim` subdirectory to runtimepath (ftdetect, ftplugin, indent, lua, queries)
      local nvim_dir = plugin.dir .. "/editors/nvim"
      if vim.uv.fs_stat(nvim_dir) then
        vim.opt.rtp:append(nvim_dir)
      end
      vim.filetype.add({
        extension = {
          blood = "blood",
        },
      })

      -- Register Blood Tree-sitter parser (nvim-treesitter `main` branch, Neovim 0.12+)
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").blood = {
            install_info = { url = "https://github.com/anomalyco/tree-sitter-blood" },
          }
        end,
      })
    end,
    config = function()
      -- Enable Tree-sitter highlighting and folds when parser is installed
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "blood",
        callback = function()
          if pcall(vim.treesitter.start) then
            vim.wo[0][0].foldmethod = "expr"
            vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            vim.wo[0][0].foldlevel = 99
          end
        end,
      })

      -- Native Neovim 0.11+ LSP setup for `blood lsp`
      local blood_bin = vim.fn.executable("blood") == 1 and "blood" or vim.fn.expand("~/.blood/bin/blood")
      vim.lsp.config("blood", {
        cmd = { blood_bin, "lsp" },
        filetypes = { "blood" },
        root_dir = function(bufnr, on_dir)
          local name = vim.api.nvim_buf_get_name(bufnr)
          local root = vim.fs.root(name, "workspace.blood")
            or vim.fs.root(name, "package.blood")
            or vim.fs.root(name, ".git")
          if root then
            on_dir(root)
          end
        end,
      })
      vim.lsp.enable("blood")
    end,
  },
}
