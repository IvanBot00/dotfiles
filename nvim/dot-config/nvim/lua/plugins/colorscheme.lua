-- Each file in lua/plugins/ returns a table of plugin specs.
return { 
  {
    "folke/tokyonight.nvim",
    lazy = false,      -- load at startup
    priority = 1000,   -- before other plugins
    config = function()
      vim.cmd.colorscheme("tokyonight")
    end,
  },
}
