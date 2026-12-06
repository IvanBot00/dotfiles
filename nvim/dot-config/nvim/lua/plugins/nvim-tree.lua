return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<C-b>",      "<cmd>NvimTreeToggle<cr>",   desc = "Explorer" },
    { "<leader>tf", "<cmd>NvimTreeFindFile<cr>", desc = "Reveal current file" },
  },
  opts = {
    view = { width = 32 },
    update_focused_file = { enable = true },
    git = { enable = true },
  },
}
