vim.pack.add { { src = 'https://github.com/blazkowolf/gruber-darker.nvim' } }

require('gruber-darker').setup {
  bold = false,
  italic = {
    strings = false,
    comments = true,
    operators = false,
    folds = true,
  },
  invert = { signs = false, tabline = false, visual = false },
  undercurl = true,
  underline = true,
}

local function apply_gruber_darker_overrides()
  local white = '#ffffff'
  local function_color = '#99A5C5'
  local comment_color = '#5F5E5E'

  local groups = {
    Comment = { fg = comment_color },
    ['@comment'] = { fg = comment_color, italic = false },
    ['@comment.documentation.typescript'] = { fg = comment_color, italic = false },
    ------------------------------------------------------------------
    -- Functions
    ------------------------------------------------------------------
    Function = { fg = function_color },
    ['@function'] = { fg = function_color },
    ['@function.call'] = { fg = function_color },
    ['@function.builtin'] = { fg = function_color },
    ['@method'] = { fg = function_color },
    ['@method.call'] = { fg = function_color },
    ['@lsp.type.function'] = { fg = function_color },
    ['@lsp.type.method'] = { fg = function_color },

    ------------------------------------------------------------------
    -- Properties / Fields
    ------------------------------------------------------------------
    ['@property'] = { fg = white },
    ['@property.lua'] = { fg = white },

    ['@field'] = { fg = white },
    ['@field.lua'] = { fg = white },

    ['@member'] = { fg = white },

    ['@variable.member'] = { fg = white },
    ['@variable.member.lua'] = { fg = white },
    ['@variable.member.ts'] = { fg = white },
    ['@variable.member.tsx'] = { fg = white },

    ['@lsp.type.property'] = { fg = white },
    ['@lsp.type.property.lua'] = { fg = white },
    ['@lsp.type.property.typescript'] = { fg = white },
    ['@lsp.type.property.typescriptreact'] = { fg = white },

    ['@lsp.type.variable'] = { fg = white },

    -- Optional semantic token modifiers
    ['@lsp.typemod.property.declaration'] = { fg = white },
    ['@lsp.typemod.property.readonly'] = { fg = white },
    ['@lsp.typemod.property.defaultLibrary'] = { fg = white },

    -- render-markdown inline code with no background
    RenderMarkdownCodeInline = { bg = 'none' },
  }
  for group, settings in pairs(groups) do
    vim.api.nvim_set_hl(0, group, settings)
  end
end

vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('gruber-darker-overrides', { clear = true }),
  pattern = 'gruber-darker',
  callback = function()
    vim.schedule(apply_gruber_darker_overrides)
  end,
})

vim.cmd.colorscheme 'gruber-darker'
