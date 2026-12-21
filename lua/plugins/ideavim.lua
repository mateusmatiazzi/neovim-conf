-- IdeaVim-style keymaps and plugin overrides for LazyVim
return {
  -- Relocate conflicting <leader>f*, <leader>g*, <leader>e, and <leader>n keymaps
  -- so IdeaVim single-letter leader bindings trigger immediately without timeout delay.
  {
    "folke/snacks.nvim",
    keys = {
      -- Disable conflicting LazyVim default prefixes
      { "<leader>e", false },
      { "<leader>n", false },
      { "<leader>fb", false },
      { "<leader>fB", false },
      { "<leader>fc", false },
      { "<leader>fe", false },
      { "<leader>fE", false },
      { "<leader>ff", false },
      { "<leader>fF", false },
      { "<leader>fg", false },
      { "<leader>fp", false },
      { "<leader>fr", false },
      { "<leader>fR", false },
      { "<leader>ft", false },
      { "<leader>fT", false },
      { "<leader>gb", false },
      { "<leader>gB", false },
      { "<leader>gd", false },
      { "<leader>gD", false },
      { "<leader>gf", false },
      { "<leader>gg", false },
      { "<leader>gG", false },
      { "<leader>gi", false },
      { "<leader>gI", false },
      { "<leader>gl", false },
      { "<leader>gL", false },
      { "<leader>gp", false },
      { "<leader>gP", false },
      { "<leader>gs", false },
      { "<leader>gS", false },
      { "<leader>gY", false },

      -- IdeaVim core navigation and search bindings
      { "<leader>g", LazyVim.pick("files"), desc = "Goto File" },
      { "<leader>f", LazyVim.pick("live_grep"), desc = "Find in Path (Grep)" },
      { "<leader>a", function() Snacks.picker.commands() end, desc = "Goto Action (Commands)" },
      { "<leader>n", function() Snacks.explorer() end, desc = "Toggle File Explorer" },

      -- Relocated LazyVim Git bindings under <leader>G
      { "<leader>Gg", function() Snacks.lazygit({ cwd = LazyVim.root.git() }) end, desc = "Lazygit (Root Dir)" },
      { "<leader>GG", function() Snacks.lazygit() end, desc = "Lazygit (cwd)" },
      { "<leader>Gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
      { "<leader>Gd", function() Snacks.picker.git_diff() end, desc = "Git Diff (Hunks)" },
      { "<leader>Gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
      { "<leader>Gf", function() Snacks.picker.git_log_file() end, desc = "Git Current File History" },
      { "<leader>Gb", function() Snacks.picker.git_log_line() end, desc = "Git Blame Line" },
      { "<leader>GS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },

      -- Relocated LazyVim extra File/Notification pickers under <leader>F and <leader>N
      { "<leader>Fr", LazyVim.pick("oldfiles"), desc = "Recent Files" },
      { "<leader>Fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
      { "<leader>Fc", LazyVim.pick.config_files(), desc = "Find Config File" },
      { "<leader>Fp", function() Snacks.picker.projects() end, desc = "Projects" },
      { "<leader>Ft", function() Snacks.terminal(nil, { cwd = LazyVim.root() }) end, desc = "Terminal (Root Dir)" },
      { "<leader>N", function() Snacks.picker.notifications() end, desc = "Notification History" },
    },
  },

  -- Map f / F to Flash Jump / Treesitter (AceJump / AceTargetAction equivalents)
  {
    "folke/flash.nvim",
    opts = {
      modes = {
        char = { enabled = false },
      },
    },
    keys = {
      { "f", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash Jump (AceAction)" },
      { "F", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter (AceTargetAction)" },
    },
  },

  -- Add `gi` for Goto Implementation on all LSP servers
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      opts.servers["*"] = opts.servers["*"] or {}
      opts.servers["*"].keys = opts.servers["*"].keys or {}
      table.insert(opts.servers["*"].keys, {
        "gi",
        vim.lsp.buf.implementation,
        desc = "Goto Implementation",
      })
    end,
  },

  -- Relocate buffer-local GitSigns hunk mappings from <leader>gh* to <leader>Gh*
  -- so <leader>g (Goto File) never waits for timeout inside Git repositories.
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      on_attach = function(buffer)
        local gs = package.loaded.gitsigns
        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc, silent = true })
        end

        map("n", "]h", function()
          if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
          else
            gs.nav_hunk("next")
          end
        end, "Next Hunk")
        map("n", "[h", function()
          if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
          else
            gs.nav_hunk("prev")
          end
        end, "Prev Hunk")
        map("n", "]H", function() gs.nav_hunk("last") end, "Last Hunk")
        map("n", "[H", function() gs.nav_hunk("first") end, "First Hunk")
        map({ "n", "x" }, "<leader>Ghs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")
        map({ "n", "x" }, "<leader>Ghr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")
        map("n", "<leader>GhS", gs.stage_buffer, "Stage Buffer")
        map("n", "<leader>Ghu", gs.undo_stage_hunk, "Undo Stage Hunk")
        map("n", "<leader>GhR", gs.reset_buffer, "Reset Buffer")
        map("n", "<leader>Ghp", gs.preview_hunk_inline, "Preview Hunk Inline")
        map("n", "<leader>Ghb", function() gs.blame_line({ full = true }) end, "Blame Line")
        map("n", "<leader>GhB", function() gs.blame() end, "Blame Buffer")
        map("n", "<leader>Ghd", gs.diffthis, "Diff This")
        map("n", "<leader>GhD", function() gs.diffthis("~") end, "Diff This ~")
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "GitSigns Select Hunk")
      end,
    },
  },

  -- Update which-key group labels for relocated <leader>G and <leader>F prefixes
  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        { "<leader>G", group = "git" },
        { "<leader>Gh", group = "hunks", mode = { "n", "x" } },
        { "<leader>F", group = "file/extra" },
      },
    },
  },
}
