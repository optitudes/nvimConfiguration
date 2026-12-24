-- nvim-lspconfig aporta las configuraciones base de cada servidor.
-- Nuestra configuración vive en lua/config/lsp/ y after/lsp/
return {
  "neovim/nvim-lspconfig",
  lazy = false,
  dependencies = { "mason-org/mason.nvim", "saghen/blink.cmp" },
  config = function()
    require("config.lsp")
  end,
}
