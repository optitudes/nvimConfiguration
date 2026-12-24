-- LSP oficial de Laravel (se instala con Composer, no con Mason)
return {
  cmd = { "laravel-lsp" },
  filetypes = { "php", "blade" },
  -- Solo arranca en proyectos que tengan el archivo "artisan"
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, "artisan")
    if root then
      on_dir(root)
    end
  end,
}
