return {
  "neovim/nvim-lspconfig",
  config = function()
    local servers = {
      zls = "zls",
      rust_analyzer = "rust-analyzer",
      clangd = "clangd", 
    }
    for name, bin in pairs(servers) do
      if vim.fn.executable(bin) == 1 then
        vim.lsp.enable(name)
      end
    end
  end,
}
