-- Punto de entrada del LSP
require("config.lsp.diagnostics")
require("config.lsp.keymaps")

-- Para agregar un lenguaje: añade su nombre aquí
-- (y su herramienta en lua/plugins/mason.lua)
vim.lsp.enable({
  "intelephense", -- PHP
  "laravel_lsp",  -- Laravel y Blade
})
