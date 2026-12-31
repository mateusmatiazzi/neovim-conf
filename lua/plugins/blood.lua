return {
  {
    "anomalyco/blood",
    lazy = false,
    init = function(plugin)
      -- Ensure ~/.blood/bin is on PATH even when Neovim is launched from a GUI
      local blood_dir = vim.fn.expand("~/.blood/bin")
      if vim.uv.fs_stat(blood_dir) and not (vim.env.PATH or ""):find(blood_dir, 1, true) then
        vim.env.PATH = blood_dir .. ":" .. (vim.env.PATH or "")
      end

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
      local function attach_blood_ts(buf)
        if pcall(vim.treesitter.start, buf, "blood") then
          for _, win in ipairs(vim.fn.win_findbuf(buf)) do
            vim.wo[win][0].foldmethod = "expr"
            vim.wo[win][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            vim.wo[win][0].foldlevel = 99
          end
        end
      end

      -- Enable Tree-sitter highlighting and folds when parser is installed
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "blood",
        callback = function(args)
          attach_blood_ts(args.buf)
        end,
      })

      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype == "blood" then
          attach_blood_ts(buf)
        end
      end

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
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      if not vim.tbl_contains(opts.ensure_installed, "blood") then
        table.insert(opts.ensure_installed, "blood")
      end
    end,
  },
  {
    "nvim-mini/mini.icons",
    opts = {
      file = {
        ["package.blood"] = { glyph = "󰏗", hl = "MiniIconsRed" },
        ["workspace.blood"] = { glyph = "󰏗", hl = "MiniIconsRed" },
      },
      extension = {
        blood = { glyph = "󰖌", hl = "MiniIconsRed" },
      },
      filetype = {
        blood = { glyph = "󰖌", hl = "MiniIconsRed" },
      },
    },
  },
}
