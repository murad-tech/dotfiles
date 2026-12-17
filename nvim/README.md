# Neovim Configuration

Personal Neovim setup built on Neovim's native `vim.pack` plugin manager, `gruvbox` colorscheme, and `Space` as the leader key.

![Neovim screenshot](./screenshot.png)

## Requirements

- Neovim 0.12+ (uses built-in `vim.pack` and `vim.lsp.config`)
- `git` and `make` (builds `telescope-fzf-native.nvim` and `LuaSnip` jsregexp on install/update)
- `ripgrep` (used by Telescope live grep and `grug-far.nvim`)
- A Nerd Font (used by `nvim-web-devicons` and `blink.cmp`)
- Java 21 at `~/.sdkman/candidates/java/21.0.0.0+35-open` for `jdtls`, plus `javac` and `java` on `PATH` for the Java runner

## Setup

Symlink this directory to `~/.config/nvim`:

```sh
ln -s ~/dotfiles/nvim ~/.config/nvim
```

Start `nvim`. On first launch:
- `vim.pack` installs the plugins pinned in `nvim-pack-lock.json`
- `PackChanged` hooks compile native extensions and run `:TSUpdate`
- Mason installs the configured language servers, formatters, and Java debug tools

To check or manage Mason tools manually, run `:Mason`.

## Directory Layout

```text
nvim/
├── init.lua                # Entry point, PackChanged hooks, colorscheme
├── nvim-pack-lock.json     # Pinned plugin versions for vim.pack
├── stylua.toml             # Lua formatter settings
└── lua/
    ├── utils.lua           # GitHub URL helper for vim.pack
    ├── core/
    │   ├── options.lua     # Editor options (4-space indent, relative numbers, clipboard, undofile)
    │   ├── keymaps.lua     # Leader, window nav, file tree, Java run, diagnostics
    │   ├── diagnostics.lua # Diagnostic virtual text and auto-float on jump
    │   ├── emptybuffer.lua # Auto-cleans unmodified [No Name] buffers when opening files
    │   └── javarun.lua     # Compiles and runs the current Java file in a bottom console
    └── plugins/
        ├── init.lua        # Loads plugin modules in order
        ├── autocmp.lua     # blink.cmp + LuaSnip
        ├── breadcrumbs.lua # nvim-navic winbar + nvim-navbuddy popup
        ├── bufferline.lua  # Top buffer tabs
        ├── conform.lua     # Format on save and manual format
        ├── context.lua     # Sticky scope lines (nvim-treesitter-context)
        ├── dap.lua         # nvim-dap + dap-ui + virtual text + jdtls debug glue
        ├── gitsigns.lua    # Git hunk signs in the gutter
        ├── grugfar.lua     # Workspace search and replace
        ├── indent.lua      # Vertical indent guides (indent-blankline)
        ├── lsp.lua         # LSP attach maps, Mason, and server configs
        ├── neotree.lua     # Right-side file explorer
        ├── statusline.lua  # Global lualine statusline
        ├── telescope.lua   # Fuzzy finder + fzf-native
        ├── terminal.lua    # Bottom toggleterm panel
        ├── treesitter.lua  # Parsers, highlighting, and indentation
        ├── undotree.lua    # Local undo history viewer
        └── whichkey.lua    # Leader keymap menu
```

## LSP, Formatting, and Debugging

### Language Servers

Configured in `lua/plugins/lsp.lua` and installed automatically via `mason-tool-installer`:

| Server | Notes |
| --- | --- |
| `lua_ls` | Configured for Neovim LuaJIT runtime; formatting disabled in favor of `stylua` |
| `pyright` | Python type checking and navigation |
| `tsc` | TypeScript |
| `jdtls` | Runs with Java 21 from SDKMAN, Lombok javaagent, `java-debug-adapter`, and `java-test` |

### Formatters

Configured in `lua/plugins/conform.lua`. Format on save is enabled (500ms timeout) with LSP formatting as fallback (used for Java via `jdtls`).

| Filetype | Formatter |
| --- | --- |
| Lua | `stylua` |
| Python | `ruff` |
| JS, TS, JSX, TSX, JSON, YAML, HTML, CSS, Markdown | `prettierd` (fallback: `prettier`) |

### Java Run and Debug

- `<leader>rj` saves the current `.java` file, compiles it into a temp directory with `javac`, and runs its main class in a dedicated bottom terminal (`toggleterm` id `100`).
- `<leader>dj` refreshes `jdtls` main class configs and starts a `nvim-dap` debug session. `dap-ui` opens on start and closes when the session ends.

## Keymaps

Leader is `Space`. Press `<leader>` and wait to open the `which-key` menu.

### General and Windows

| Key | Mode | Action |
| --- | --- | --- |
| `jk` | Insert | Exit insert mode (`<Esc>`) |
| `<leader>e` | Normal | Toggle Neo-tree file explorer (falls back to netrw) |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Normal | Move between split windows |
| `<C-q>` | Normal | Close current window |
| `<C-\>` | Normal | Toggle bottom terminal |
| `<leader>q` | Normal | Open diagnostic location list |

### Buffers

| Key | Action |
| --- | --- |
| `<Tab>` / `<S-Tab>` | Next / previous buffer |
| `<leader>bp` | Pick buffer |
| `<leader>bc` | Pick buffer to close |
| `<leader>bd` | Delete current buffer |
| `<leader>bh` / `<leader>bl` | Close buffers to the left / right |
| `<leader>bse` / `<leader>bsd` | Sort buffers by extension / directory |

### Find and Replace

| Key | Action |
| --- | --- |
| `<leader>ff` | Find files (Telescope) |
| `<leader>fr` | Recent files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Open buffers |
| `<leader>fh` | Help tags |
| `<leader>fs` | Project LSP symbols |
| `<leader>fS` | Document LSP symbols |
| `<leader>sr` | Search and replace in files (`grug-far`, prefilled with word under cursor) |

### LSP, Completion, and Code

| Key | Mode | Action |
| --- | --- | --- |
| `gd` | Normal | Go to definition |
| `grD` | Normal | Go to declaration |
| `gi` | Normal | Go to implementation |
| `gr` | Normal | Go to references |
| `gy` | Normal | Go to type definition |
| `gra` | Normal, Visual | Code action |
| `<leader>rn` | Normal | Rename symbol |
| `<leader>th` | Normal | Toggle inlay hints |
| `<leader>nb` | Normal | Open `nvim-navbuddy` symbol navigation popup |
| `<leader>cf` | Normal, Visual | Format buffer or selection |
| `<leader>ul` | Normal | Toggle undo tree |
| `<CR>` | Insert | Accept completion (`blink.cmp`) |
| `<Tab>` / `<S-Tab>` | Insert | Next / previous completion item or snippet jump |

### Run and Debug

| Key | Action |
| --- | --- |
| `<leader>rj` | Compile and run current Java file |
| `<leader>rt` | Toggle Java run console |
| `<leader>dj` | Launch Java main class debugger (Java buffers) |
| `<leader>dc` | Start or continue debug session |
| `<leader>db` | Toggle breakpoint |
| `<leader>dC` | Clear all breakpoints |
| `<leader>do` | Step over |
| `<leader>di` | Step into |
| `<leader>dO` | Step out |
| `<leader>dQ` | Terminate debug session |
| `<leader>du` | Toggle DAP UI |
