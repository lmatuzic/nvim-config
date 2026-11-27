vim.pack.add { { src = 'https://github.com/stevearc/oil.nvim' } }

require('oil').setup {
  default_file_explorer = true,
  columns = vim.g.have_nerd_font and { 'icon' } or {},
  float = {
    padding = 2,
    max_width = 0.9,
    max_height = 0.9,
    border = 'rounded',
  },
  view_options = {
    show_hidden = true,
  },
}

vim.keymap.set('n', '<leader>e', function() require('oil').open_float() end, { desc = 'Open [E]xplorer (oil, popup)' })
