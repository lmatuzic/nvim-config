# My Neovim config

Personal Neovim setup for web development (TypeScript/JS, CSS/SCSS, Tailwind, Lua),
built on **Neovim 0.12+** using the built-in `vim.pack` plugin manager — no distro,
every file is meant to be read and edited.

## Requirements (macOS)

```sh
xcode-select --install                      # build tools (make, clang)
brew install neovim git ripgrep node        # editor + telescope grep + Mason npm packages
brew install tree-sitter-cli                # compiles treesitter parsers (required!)
brew install lazygit                        # git TUI for <leader>gg
```

## Requirements (Linux)

Clipboard sync needs an X11 (`xclip`) or Wayland (`wl-clipboard`) session.

**Arch** — everything is in the official repos and current:

```sh
sudo pacman -S --needed git make base-devel ripgrep nodejs npm curl xclip neovim lazygit tree-sitter
```

**Debian/Ubuntu** (adapt package names to your distro):

```sh
sudo apt install git make build-essential ripgrep nodejs npm curl xclip
```

Two packages usually need manual installs on Debian/Ubuntu, since distro versions lag:

- **Neovim 0.12+** — distro packages are often older; grab the prebuilt
  [`nvim-linux-x86_64.tar.gz`](https://github.com/neovim/neovim/releases) and unpack it on your PATH
- **tree-sitter-cli** and **lazygit** — download the release binaries from
  [tree-sitter releases](https://github.com/tree-sitter/tree-sitter/releases) and
  [lazygit releases](https://github.com/jesseduffield/lazygit/releases), extract and put them on your PATH

## Setup

```sh
git clone https://github.com/lmatuzic/nvim ~/.config/nvim
nvim
```

First launch does everything automatically:
- `vim.pack` clones all plugins
- Mason installs the language servers (ts_ls, cssls, tailwindcss, lua_ls), stylua and oxfmt
- treesitter parsers download and compile

Restart once after the first run finishes installing.

Note: Mason installs binaries, but only LSP servers listed in the `servers` table
in `lua/plugins/lsp.lua` actually attach. Tools you install via `:Mason` manually
stay dormant until you add them there.

## Keymaps

| Key | Action |
|---|---|
| `<leader>e` | File explorer (oil, popup) |
| `<leader>gg` | lazygit |
| `<leader>sf` / `<leader>sg` | Find files / live grep |
| `<leader><leader>` | Switch open buffers |
| `K` | Diagnostics popup on token, else LSP hover |
| `<leader>cd` | All diagnostics on the line |
| `grd` / `<C-]>` | Go to definition |
| `<C-o>` / `<C-t>` | Jump back |
| `grn` / `gra` | Rename / code action |
| `<leader>f` | Format buffer (oxfmt on JS/TS) |
| `<leader>mp` | Markdown preview in browser (markdown files) |

Autoformat on save is enabled for js/jsx/ts/tsx (oxfmt) and css/scss (cssls).

## Structure

```
lua/
├── config/        # options, keymaps, shared border config
└── plugins/       # one file per plugin, loaded from plugins/init.lua
```
