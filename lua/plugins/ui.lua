-- UI customizations: instant scope indent guide and GoLand Darcula theme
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

  -- GoLand / JetBrains Darcula theme
  {
    "xiantang/darcula-dark.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("darcula").setup({
        override = function()
          return {
            dark = "#1c1b1d", -- Main editor background (ZenNotes canvas)
            very_dark_gray = "#141315", -- Darker surfaces (ZenNotes sidebar)
            background = "#252427", -- CursorLine / subtle selection surface
            dark_grey = "#232225", -- StatusLine surface
            dark_charcoal_gray = "#272629", -- Subtle chrome / borders
          }
        end,
        opt = {
          integrations = {
            telescope = false,
            snacks = true,
            lualine = true,
            lsp_semantics_token = true,
            nvim_cmp = false,
            dap_nvim = false,
          },
        },
      })
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "darcula-dark",
    },
  },
}
