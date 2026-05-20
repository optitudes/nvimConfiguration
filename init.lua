require("config.lazy")
vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- Configuraciones básicas de vim (opcional)
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4 
vim.opt.tabstop = 4
vim.o.background = "dark" -- or "light" for light mode
      vim.cmd("colorscheme duskfox") -- o duskfox, dayfox, nordfox, etc.
-- Configuraciones de telescope
vim.keymap.set('n', '<leader>ff', '<cmd>Telescope find_files<cr>')
vim.keymap.set('n', '<leader>fg', '<cmd>Telescope live_grep<cr>')
vim.keymap.set('n', '<leader>fb', '<cmd>Telescope buffers<cr>')
-- Configuraciones de bufferline
vim.keymap.set('n', '<S-l>', '<cmd>BufferLineCycleNext<CR>')  -- Shift+L → der
vim.keymap.set('n', '<S-h>', '<cmd>BufferLineCyclePrev<CR>')  -- Shift+H → izq
-- Visualizar mensajes de warnings generados por los lsp
vim.keymap.set('n', '<leader>w', vim.diagnostic.open_float, { desc = "Ver mensaje de diagnóstico" })


vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function()
    require("config.jdtls").setup()
  end,
})
