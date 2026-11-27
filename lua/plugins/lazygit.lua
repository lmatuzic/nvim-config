vim.pack.add { { src = 'https://github.com/kdheepak/lazygit.nvim' } }

vim.g.lazygit_floating_window_scaling_factor = 0.9
vim.g.lazygit_floating_window_winblend = 0

local lazygit = require 'lazygit'

vim.keymap.set('n', '<leader>gg', function()
  local file = vim.api.nvim_buf_get_name(0)
  local root = file ~= '' and vim.fs.root(file, '.git') or nil
  lazygit.lazygit(root or vim.uv.cwd())
end, { desc = 'Git [L]azygit (repo root)' })

vim.keymap.set('n', '<leader>gG', function() lazygit.lazygit(vim.uv.cwd()) end, { desc = 'Lazygit (cwd)' })
vim.keymap.set('n', '<leader>gf', lazygit.lazygitfiltercurrentfile, { desc = 'Lazygit (current [f]ile history)' })
vim.keymap.set('n', '<leader>gl', lazygit.lazygitlog, { desc = 'Lazygit commit [l]og' })
