local function run_build(name, cmd, cwd)
  local result = vim.system(cmd, { cwd = cwd }):wait()

  if result.code ~= 0 then
    local stderr = result.stderr or ''
    local stdout = result.stdout or ''
    local output = stderr ~= '' and stderr or stdout

    if output == '' then output = 'No output from build command.' end
    vim.notify(('Build failed for %s:\n%s'):format(name, output), vim.log.levels.ERROR)
  end
end

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind

    if kind ~= 'install' and kind ~= 'update' then return end

    if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
      run_build(name, { 'make' }, ev.data.path)
      return
    end

    if name == 'LuaSnip' then
      if vim.fn.has 'win32' ~= 1 and vim.fn.executable 'make' == 1 then run_build(name, { 'make', 'install_jsregexp' }, ev.data.path) end
      return
    end

    if name == 'nvim-treesitter' then
      if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
      vim.cmd 'TSUpdate'
      return
    end

    if name == 'markdown-preview.nvim' then
      -- Downloads the prebuilt preview app into the plugin's app/ directory
      vim.cmd.packadd 'markdown-preview.nvim'
      vim.fn['mkdp#util#install']()
      return
    end
  end,
})

-- Order matters: colorscheme first, pickers/LSP before their consumers.
require 'plugins.colorscheme'
require 'plugins.ui'
require 'plugins.telescope'
require 'plugins.lsp'
require 'plugins.completion'
require 'plugins.formatting'
require 'plugins.treesitter'
require 'plugins.markdown'
require 'plugins.lazygit'
require 'plugins.oil'
