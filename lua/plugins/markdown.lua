-- Markdown y Mermaid dentro de Neovim, sin navegador
return {
  -- Formato del texto Markdown
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
    opts = {
      code = { disable = { "mermaid" } }, -- los diagramas los dibuja el otro
    },
  },
  -- Diagramas Mermaid dibujados con caracteres
  {
    "neo-f/beautiful-mermaid.nvim",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {},
  },
}
