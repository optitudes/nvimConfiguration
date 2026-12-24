-- Atajos activos solo cuando hay un LSP conectado.
-- Neovim ya trae: K, grn, gra, grr, gri, gO, [d, ]d
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp_keymaps", { clear = true }),
  callback = function(event)
    local function map(keys, action, desc)
      vim.keymap.set("n", keys, action, { buffer = event.buf, desc = desc })
    end

    map("gd", vim.lsp.buf.definition, "Ir a la definición")
    map("gD", vim.lsp.buf.declaration, "Ir a la declaración")
    map("<leader>cd", vim.diagnostic.open_float, "Ver diagnóstico")
  end,
})
