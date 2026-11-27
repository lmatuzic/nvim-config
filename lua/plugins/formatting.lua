local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'stevearc/conform.nvim' }
require('conform').setup {
  notify_on_error = false,
  format_on_save = function(bufnr)
    -- Filetypes that autoformat on save (JS/TS family via oxfmt, CSS/SCSS via the cssls LSP fallback below)
    local enabled_filetypes = {
      css = true,
      javascript = true,
      javascriptreact = true,
      scss = true,
      typescript = true,
      typescriptreact = true,
    }

    if enabled_filetypes[vim.bo[bufnr].filetype] then
      return { timeout_ms = 2000 }
    else
      return nil
    end
  end,
  default_format_opts = {
    lsp_format = 'fallback', -- Use external formatters if configured below, otherwise use LSP formatting
  },
  formatters_by_ft = {
    javascript = { 'oxfmt' },
    javascriptreact = { 'oxfmt' },
    typescript = { 'oxfmt' },
    typescriptreact = { 'oxfmt' },
    -- javascript = { 'prettierd', 'prettier', stop_after_first = true },
  },
}

vim.keymap.set({ 'n', 'v' }, '<leader>f', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })
