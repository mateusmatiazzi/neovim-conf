-- UI customizations: instant scope indent guide and official IntelliJ IDEA Dark theme
return {
  -- Disable scope highlight animation so the indent guide updates immediately
  {
    "folke/snacks.nvim",
    opts = {
      indent = {
        animate = {
          enabled = false,
        },
      },
    },
  },

  -- JetBrains / IntelliJ IDEA Dark theme (official IntelliJ palette)
  {
    "nickkadutskyi/jb.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      snacks = {
        explorer = {
          enabled = true,
        },
      },
    },
    config = function(_, opts)
      require("jb").setup(opts)
      vim.o.background = "dark"
      vim.cmd.colorscheme("jb")
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "jb",
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = "jb"
    end,
  },
}
