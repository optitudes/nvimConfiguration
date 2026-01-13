return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup {
       view = {
        width = "70%",  -- Ancho del 50% de la pantalla
        side = "left",  -- Opcional: especificar el lado (left o right)
      },
    }

    -- Mapeo: Space + e abre/cierra el explorador
    vim.keymap.set(
      "n",            -- modo normal
      "<leader>e",    -- Space + e
      ":NvimTreeToggle<CR>",
      { desc = "Abrir explorador de archivos" }
    )
  end,
}

