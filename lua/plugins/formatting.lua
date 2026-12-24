-- Formateo al guardar. Usa vendor/bin/pint del proyecto si existe.
return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function() require("conform").format({ async = true }) end,
      desc = "Formatear archivo",
    },
  },
  opts = {
    formatters_by_ft = {
      php = { "pint" },
      blade = { "blade-formatter" },
    },
    format_on_save = { timeout_ms = 3000 },
  },
}
