vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- Configuraciones básicas de vim (opcional)
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4 
vim.opt.tabstop = 4
require("config.lazy")
vim.o.background = "dark" -- or "light" for light mode
vim.cmd([[colorscheme gruvbox]])
-- Configuraciones de telescope
vim.keymap.set('n', '<leader>ff', '<cmd>Telescope find_files<cr>')
vim.keymap.set('n', '<leader>fg', '<cmd>Telescope live_grep<cr>')
vim.keymap.set('n', '<leader>fb', '<cmd>Telescope buffers<cr>')

vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function()
    require("config.jdtls").setup()
  end,
})
