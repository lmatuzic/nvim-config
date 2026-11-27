local padding_border = require 'config.border'

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = padding_border, source = 'if_many', max_width = 100, max_height = 25 },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_text = true, 
  virtual_lines = false, 
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float {
        bufnr = bufnr,
        scope = 'cursor',
        focus = false,
      }
    end,
  },
}

vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
vim.keymap.set('n', '<leader>cd', function() vim.diagnostic.open_float() end, { desc = 'Line [D]iagnostics' })

-- Global K fallback for buffers without an attached LSP
vim.keymap.set('n', 'K', function()
  local lnum = vim.api.nvim_win_get_cursor(0)[1] - 1

  if #vim.diagnostic.get(0, { lnum = lnum }) > 0 then
    vim.diagnostic.open_float { scope = 'cursor' }
  elseif #vim.lsp.get_clients { bufnr = 0 } > 0 then
    vim.lsp.buf.hover { border = padding_border, max_width = 100, max_height = 25 }
  else
    vim.notify('K: no diagnostics on this line and no LSP attached for this filetype', vim.log.levels.INFO)
  end
end, { desc = 'Hover / [D]iagnostic popup' })

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})
