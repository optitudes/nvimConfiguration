-- Ajustes de PHP. Se combinan con los de nvim-lspconfig.
return {
  settings = {
    intelephense = {
      files = { maxSize = 5000000 },  -- permite archivos grandes (helpers de IDE)
      format = { enable = false },    -- formatea Pint, no Intelephense
    },
  },
}
