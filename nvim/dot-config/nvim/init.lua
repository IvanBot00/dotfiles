vim.g.mapleader = " "          -- <leader> key, used in your own keymaps

-- Options (:help option-list)
local o = vim.opt
o.number = true                -- line numbers
o.relativenumber = true
o.expandtab = true             -- tabs -> spaces
o.shiftwidth = 2
o.tabstop = 2
o.ignorecase = true            -- case-insensitive search...
o.smartcase = true             -- ...unless you type a capital
o.termguicolors = true
o.clipboard = "unnamedplus"    -- share system clipboard
o.undofile = true              -- persistent undo
o.signcolumn = "yes"

-- Keymaps: vim.keymap.set(mode, lhs, rhs, opts)
vim.keymap.set("n", "<leader>w", "<cmd>write<cr>", { desc = "Save" })
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>")
-- Helix-style line start/end
vim.keymap.set({ "n", "v" }, "gh", "^", { desc = "Line start" })
vim.keymap.set({ "n", "v" }, "gl", "$", { desc = "Line end" })

-- Diagnostics: show message inline (off by default in 0.11), float on demand
vim.diagnostic.config({ virtual_text = true, severity_sort = true })
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })

-- LSP inlay hints (type/param hints), if the server provides them
vim.lsp.inlay_hint.enable(true)

-- Plugin manager (lazy.nvim)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- Loads every file in lua/plugins/*.lua; each returns a list of plugin specs
require("lazy").setup("plugins")
