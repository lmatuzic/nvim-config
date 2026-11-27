-- Blank-cell "border" that gives floating popups (diagnostics, LSP hover) one
-- cell of padding on every side, since Neovim floats have no padding option.
-- Border cells use the popup background highlight, so they read as padding.
return {
  { ' ', 'NormalFloat' },
  { ' ', 'NormalFloat' },
  { ' ', 'NormalFloat' },
  { ' ', 'NormalFloat' },
  { ' ', 'NormalFloat' },
  { ' ', 'NormalFloat' },
  { ' ', 'NormalFloat' },
  { ' ', 'NormalFloat' },
}
