vim.pack.add { { src = 'https://github.com/MeanderingProgrammer/render-markdown.nvim' } }
require('render-markdown').setup {
  code = {
    disable_background = true,
  },
}

-- Browser preview: renders the page in a browser tab with synced scrolling.
--   :MarkdownPreview / :MarkdownPreviewStop / :MarkdownPreviewToggle
--   <leader>mp  toggle from within a markdown buffer
vim.pack.add { { src = 'https://github.com/iamcco/markdown-preview.nvim' } }

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('markdown-preview-keymap', { clear = true }),
  pattern = 'markdown',
  callback = function(args)
    vim.keymap.set('n', '<leader>mp', '<cmd>MarkdownPreviewToggle<CR>', { buffer = args.buf, desc = 'Markdown preview (browser)' })
  end,
})
