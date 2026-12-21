# Neovim Configuration

Personal Neovim configuration based on **LazyVim**, tailored with IdeaVim-style keybindings, a GoLand Darcula syntax theme over a ZenNotes-style dark background, and out-of-the-box support for **Go**, **Java**, and **Python**.

## Highlights

- **Base:** [LazyVim](https://www.lazyvim.org/) on Neovim `>= 0.13`
- **Keymaps:** `<Space>` as `<leader>` with IdeaVim-inspired navigation (`<Space>g` goto file, `<Space>f` grep, `<Space>a` commands, `<Space>n` explorer, `<Space>e` next error, `<Space>r` format, `f`/`F` Flash jump, `gi` goto implementation, `<C-\>` / `<C-->` splits, `<C-Tab>` / `<S-Tab>` buffers)
- **Theme & UI:** `darcula-dark` customized to `#1c1b1d` main background and `#141315` floating panels, readable `LspInlayHint` gray, and instant `snacks.indent` scope guides (animation disabled)
- **Languages:** LazyVim extras for `go`, `java`, and `python` (`gopls`, `goimports`, `gofumpt`, `golangci-lint`, `jdtls` via Homebrew with OpenJDK 21 fallback, `pyright`, `ruff`, plus Treesitter parsers)

## Prerequisites (macOS)

```bash
brew install neovim ripgrep fd fzf tree-sitter-cli lazygit openjdk@21 jdtls
```

## Fresh Setup

```bash
git clone git@github.com:mateusmatiazzi/neovim-conf.git ~/.config/nvim
nvim --headless "+Lazy! sync" +qa
```

## Updating & Pushing Changes

Edit files directly in `~/.config/nvim` (or press `<Space>Fc` inside Neovim to open any config file):

- **Inside Neovim:** press `<Space>Gg` to open `lazygit`, stage, commit, and push (`P`).
- **From terminal:**

```bash
cd ~/.config/nvim
git add -A
git commit -m "chore: update nvim config"
git push
```

## Structure

- `init.lua` — Bootstrap entrypoint
- `lazyvim.json` — Enabled LazyVim language extras
- `lua/config/options.lua` — Editor options and `JAVA_HOME` fallback
- `lua/config/keymaps.lua` — IdeaVim-style core keymaps
- `lua/config/autocmds.lua` — Custom highlight overrides (`LspInlayHint`, floating panels)
- `lua/plugins/ideavim.lua` — Snacks, Flash, LSP, and GitSigns keymap adjustments
- `lua/plugins/java.lua` — Homebrew `jdtls` integration
- `lua/plugins/ui.lua` — Darcula theme and `snacks.indent` customization
