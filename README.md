# Neovim Configuration

Personal Neovim configuration based on **LazyVim**, tailored with IdeaVim-style keybindings, the official **IntelliJ IDEA Dark** theme (`jb.nvim`), IntelliJ-style soft-wrap, and out-of-the-box support for **C#**, **Go**, **Java**, and **Python**.

## Highlights

- **Base:** [LazyVim](https://www.lazyvim.org/) on Neovim `>= 0.13`
- **Keymaps:** `<Space>` as `<leader>` with IdeaVim-inspired navigation (`<Space>g` goto file, `<Space>f` grep, `<Space>a` commands, `<Space>n` explorer, `<Space>e` next error, `<Space>r` format, `f`/`F` Flash jump, `gi` goto implementation, `<C-\>` / `<C-->` splits, `<C-Tab>` / `<S-Tab>` buffers)
- **Theme & UI:** [`nickkadutskyi/jb.nvim`](https://github.com/nickkadutskyi/jb.nvim) (official IntelliJ IDEA Dark palette with `lualine` and `snacks.explorer` styling), instant `snacks.indent` scope guides (animation disabled), and crisp Visual selection contrast
- **Soft-Wrap:** IntelliJ-style wrapping for long lines (`wrap`, `linebreak`, `breakindent`, `breakindentopt = "shift:2,min:20"`, `showbreak = "↪ "`, `smoothscroll`) with LazyVim `gj`/`gk` visual-line navigation
- **Languages:**
  - **C# / .NET:** [`seblyng/roslyn.nvim`](https://github.com/seblyng/roslyn.nvim) with Microsoft's official `roslyn-language-server` (supports `.NET 10` and `.slnx`), inlay hints, code lens, and `c_sharp` Treesitter parser
  - **Go, Java, Python:** LazyVim extras (`gopls`, `goimports`, `gofumpt`, `golangci-lint`, `jdtls` via Homebrew with OpenJDK 21 fallback, `pyright`, `ruff`, plus Treesitter parsers)

## Prerequisites

- **Terminal Font:** Install **JetBrainsMono Nerd Font** and configure it in your terminal emulator for IntelliJ typography and file/statusline icons.
- **C# / .NET 10+:**

```bash
dotnet tool install -g roslyn-language-server --prerelease --source https://pkgs.dev.azure.com/azure-public/vside/_packaging/vs-impl/nuget/v3/index.json
```

- **macOS (Homebrew):**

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
- `lua/config/options.lua` — Editor options, IntelliJ-style soft-wrap, and `JAVA_HOME` fallback
- `lua/config/keymaps.lua` — IdeaVim-style core keymaps
- `lua/config/autocmds.lua` — Custom autocmds
- `lua/plugins/csharp.lua` — Roslyn C# LSP and `c_sharp` Treesitter parser
- `lua/plugins/ideavim.lua` — Snacks, Flash, LSP, and GitSigns keymap adjustments
- `lua/plugins/java.lua` — Homebrew `jdtls` integration
- `lua/plugins/ui.lua` — IntelliJ IDEA Dark theme (`jb.nvim`), `lualine` theme, and `snacks.indent` customization
