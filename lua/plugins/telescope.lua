return {
  'nvim-telescope/telescope.nvim',
  dependencies = { 'nvim-lua/plenary.nvim' },
  config = function()
    require('telescope').setup{
        defaults = {
            file_ignore_patterns = {
              "node_modules/",
              "vendor/",
            },
          },
          pickers = {
            find_files = {
              no_ignore = true,
              hidden = true,
            },
          },
        }
  end
}
