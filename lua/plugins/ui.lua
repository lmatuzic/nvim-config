local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'NMAC427/guess-indent.nvim' }
require('guess-indent').setup {}

vim.pack.add { gh 'folke/which-key.nvim' }
require('which-key').setup {
  delay = 0,
  icons = { mappings = vim.g.have_nerd_font },
  preset = 'modern',
  win = {
    col = 0.995,   -- fraction of free space: right-anchored
    row = -1,     -- clamps to the bottom of the screen
    width = 0.25,
    padding = { 1, 1 }, -- [top/bottom, right/left]
    border = 'rounded',
  },
  spec = {
    { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
    { '<leader>c', group = 'Code' },
    { '<leader>t', group = '[T]oggle' },
    { '<leader>g', group = 'Git', mode = { 'n', 'v' } },
    { 'gr', group = 'LSP Actions', mode = { 'n' } },
  },
}

vim.pack.add { gh 'folke/todo-comments.nvim' }
require('todo-comments').setup { signs = false }
