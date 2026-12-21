-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

-- Remove any remaining LazyVim default keymaps under <leader>f* and <leader>g*
-- so <leader>f (Find in Path) and <leader>g (Goto File) trigger with zero delay.
for _, mode in ipairs({ "n", "x" }) do
  for _, m in ipairs(vim.api.nvim_get_keymap(mode)) do
    if m.lhs:match("^ [fg].+") then
      pcall(vim.keymap.del, mode, m.lhs)
    end
  end
end

-- Formatting
vim.keymap.set({ "n", "x" }, "Q", "gq", { desc = "Format with gq" })
vim.keymap.set({ "n", "x" }, "<leader>r", function()
  LazyVim.format({ force = true })
end, { desc = "Reformat Code" })

-- Diagnostics
vim.keymap.set("n", "<leader>e", function()
  vim.diagnostic.jump({
    count = vim.v.count1,
    severity = vim.diagnostic.severity.ERROR,
    float = true,
  })
end, { desc = "Goto Next Error" })

-- Selection
vim.keymap.set("n", "<C-v>", "viw", { desc = "Select Inner Word" })

-- Window splits (<C-h/j/k/l> navigation is already configured by LazyVim)
vim.keymap.set("n", "<C-->", "<cmd>split<cr>", { desc = "Split Horizontally" })
vim.keymap.set("n", "<C-\\>", "<cmd>vsplit<cr>", { desc = "Split Vertically" })

-- Buffer navigation and closing (IntelliJ tab workflow)
vim.keymap.set("n", "<C-Tab>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
vim.keymap.set("n", "<S-Tab>", "<cmd>bprevious<cr>", { desc = "Previous Buffer" })
vim.keymap.set("n", "<C-q>", function()
  Snacks.bufdelete()
end, { desc = "Close Current Buffer" })
vim.keymap.set("n", "<C-a>", function()
  Snacks.bufdelete.all()
end, { desc = "Close All Buffers" })

-- Distraction-free mode
vim.keymap.set("n", "<C-d>", function()
  Snacks.zen()
end, { desc = "Toggle Distraction-Free (Zen) Mode" })

-- Relocated LazyVim New File mapping (was <leader>fn)
vim.keymap.set("n", "<leader>Fn", "<cmd>enew<cr>", { desc = "New File" })
