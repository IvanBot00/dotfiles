return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
  keys = {
    { "<leader>gd", "<cmd>DiffviewOpen main...HEAD<cr>", desc = "Diff branch vs main" },
    { "<leader>gD", "<cmd>DiffviewOpen<cr>",             desc = "Diff working tree" },
    { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>",    desc = "File history" },
    { "<leader>gq", "<cmd>DiffviewClose<cr>",            desc = "Close diffview" },
  },
}
