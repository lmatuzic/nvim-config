-- render-markdown.nvim: renders markdown (headings, tables, checkboxes, code
-- blocks) inside the buffer while you edit it. Toggle raw/rendered with
-- `:RenderMarkdown toggle`.
vim.pack.add { { src = 'https://github.com/MeanderingProgrammer/render-markdown.nvim' } }

local opts = {}

-- Plugin default icons need a Nerd Font; fall back to plain markers so
-- headings don't render as tofu boxes without one
if not vim.g.have_nerd_font then
  opts.heading = { icons = { '# ', '## ', '### ', '#### ', '##### ', '###### ' } }
end

require('render-markdown').setup {
  -- No background behind fenced code blocks — the code sits directly on the
  -- terminal background (also applies inside hover popups)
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
