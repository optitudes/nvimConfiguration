return {
  -- Plugin principal para Java en Neovim
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",  -- solo carga cuando abres un .java
  },

  -- Mason: instala y gestiona JDTLS automáticamente
  {
    "williamboman/mason.nvim",
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = { "jdtls" },
    },
  },
}
