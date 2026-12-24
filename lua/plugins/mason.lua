-- Instala las herramientas externas (servidores y formateadores).
-- Comando útil: :Mason
return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        "intelephense",    -- LSP de PHP
        "pint",            -- formateador PHP (Laravel Pint)
        "blade-formatter", -- formateador Blade
      },
    },
  },
}
