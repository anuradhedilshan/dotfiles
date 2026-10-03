# Neovim Plugins Reference (`vim.pack`)

A comprehensive catalog of all **38 plugins** configured in this Neovim configuration (`~/.config/nvim`), managed natively via Neovim's built-in **`vim.pack`** ([documentation](https://neovim.io/doc/user/pack/)), tracked in [`nvim-pack-lock.json`](file:///home/anuradhe/.config/nvim/nvim-pack-lock.json), orchestrated by [`lua/pack.lua`](file:///home/anuradhe/.config/nvim/lua/pack.lua), and configured across [`lua/plugins/`](file:///home/anuradhe/.config/nvim/lua/plugins/).

---

## Plugin Management with `vim.pack`

Neovim's built-in package manager `vim.pack` manages plugins in the standard package path (`~/.local/share/nvim/site/pack/core/opt`).

### Available Commands & Keymaps
- **`:PackStatus`** / **`<leader>cl`**: View current status and inspect changes across all managed plugins.
- **`:PackUpdate`** / **`<leader>cu`**: Check for and download updates for all plugins (or pass specific names: `:PackUpdate telescope.nvim`). Opens a confirmation buffer where you can review changes and confirm with `:write` or discard with `:quit`.
- **`:PackDelete <plugin-name>`**: Remove a managed plugin from disk.
- **Lockfile**: Stored at [`nvim-pack-lock.json`](file:///home/anuradhe/.config/nvim/nvim-pack-lock.json), locking exact Git revisions for reproducible environments.

---

## Table of Contents

- [Overview & Quick Reference](#overview--quick-reference)
- [1. Package & Tool Management](#1-package--tool-management)
- [2. LSP & Language Intelligence](#2-lsp--language-intelligence)
- [3. Completion & Snippets](#3-completion--snippets)
- [4. Treesitter & Syntax Enhancement](#4-treesitter--syntax-enhancement)
- [5. Formatting & Linting](#5-formatting--linting)
- [6. Debugging (DAP)](#6-debugging-dap)
- [7. Search, Fuzzy Finding & Navigation](#7-search-fuzzy-finding--navigation)
- [8. Git Integration](#8-git-integration)
- [9. File Explorer & Undo Management](#9-file-explorer--undo-management)
- [10. UI, Status & Themes](#10-ui-status--themes)
- [11. AI Assistance](#11-ai-assistance)
- [12. Notes & LaTeX](#12-notes--latex)
- [13. Terminal & Multiplexing](#13-terminal--multiplexing)

---

## Overview & Quick Reference

| Plugin | Category | Config File | Description |
| :--- | :--- | :--- | :--- |
| [vim.pack](https://neovim.io/doc/user/pack/) | Built-in Manager | [`lua/pack.lua`](file:///home/anuradhe/.config/nvim/lua/pack.lua) | Native Neovim package manager |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | Tooling Manager | [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua) | Package manager for LSP, DAP, linters, and formatters |
| [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) | LSP Tooling | [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua) | Extension to mason.nvim for lspconfig |
| [mason-tool-installer.nvim](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim) | LSP Tooling | [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua) | Auto-install Mason packages |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP Core | [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua) | Configs for the built-in Neovim LSP client |
| [fidget.nvim](https://github.com/j-hui/fidget.nvim) | LSP UI | [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua) | Standalone UI for LSP progress and notifications |
| [lazydev.nvim](https://github.com/folke/lazydev.nvim) | Lua Development | [`lua/plugins/lazydev.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lazydev.lua) | Fast LuaLS setup for Neovim config & runtime |
| [blink.cmp](https://github.com/saghen/blink.cmp) | Completion | [`lua/plugins/blink-cmp.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/blink-cmp.lua) | Performant completion engine with fuzzy search |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | Snippets | [`lua/plugins/blink-cmp.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/blink-cmp.lua) | Multi-language snippet collection |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Treesitter | [`lua/plugins/treesitter.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/treesitter.lua) | Syntax highlighting, parsing, folding |
| [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) | Treesitter | [`lua/plugins/treesitter.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/treesitter.lua) | Syntax-aware motions and text objects |
| [nvim-treesitter-context](https://github.com/nvim-treesitter/nvim-treesitter-context) | Treesitter | [`lua/plugins/treesitter.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/treesitter.lua) | Shows code context / sticky headers at buffer top |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Formatter | [`lua/plugins/conform.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/conform.lua) | Code formatting on save / command |
| [nvim-lint](https://github.com/mfussenegger/nvim-lint) | Linter | [`lua/plugins/lint.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lint.lua) | Asynchronous linter integration |
| [nvim-dap](https://github.com/mfussenegger/nvim-dap) | Debugger (DAP) | [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua) | Debug Adapter Protocol client |
| [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui) | DAP UI | [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua) | UI interface for nvim-dap debugging |
| [nvim-nio](https://github.com/nvim-neotest/nvim-nio) | Async Library | [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua) | Async IO library for nvim-dap-ui |
| [mason-nvim-dap.nvim](https://github.com/jay-babu/mason-nvim-dap.nvim) | DAP Tooling | [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua) | Mason integration with nvim-dap |
| [nvim-dap-go](https://github.com/leoluz/nvim-dap-go) | DAP (Go) | [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua) | Go debugger adapter configuration (Delve) |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy Finder | [`lua/plugins/telescope.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/telescope.lua) | Fuzzy search over files, buffers, git, symbols |
| [telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim) | Extension | [`lua/plugins/telescope.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/telescope.lua) | Native C port of fzf algorithm for Telescope |
| [telescope-ui-select.nvim](https://github.com/nvim-telescope/telescope-ui-select.nvim) | Extension | [`lua/plugins/telescope.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/telescope.lua) | Hooks `vim.ui.select` into Telescope |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Core Utility | Multi-plugin dependency | Lua utility library |
| [harpoon](https://github.com/ThePrimeagen/harpoon) (harpoon2) | Navigation | [`lua/plugins/harpoon.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/harpoon.lua) | Pin and jump quickly between active files |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keymaps Guide | [`lua/plugins/which-key.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/which-key.lua) | Displays popup guide for pending key chords |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Diagnostics List | [`lua/plugins/trobule.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/trobule.lua) | Diagnostics, references, and symbol lists |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git Gutter | [`lua/plugins/gitsigns.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/gitsigns.lua) | Git gutter signs, hunk staging, inline blame |
| [neogit](https://github.com/NeogitOrg/neogit) | Git Interface | [`lua/plugins/neogit.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/neogit.lua) | Magit-like Git management interface |
| [diffview.nvim](https://github.com/sindrets/diffview.nvim) | Git Diff | [`lua/plugins/neogit.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/neogit.lua) | Side-by-side Git diff browser & merge tool |
| [oil.nvim](https://github.com/stevearc/oil.nvim) | File Explorer | [`lua/plugins/oil.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/oil.lua) | Buffer-based file manager (edit files like text) |
| [undotree](https://github.com/jiaoshijie/undotree) | Undo History | [`lua/plugins/undootree.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/undootree.lua) | Visual tree for undo and redo history |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer Tabs | [`lua/plugins/bufferline.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/bufferline.lua) | Tab bar listing open buffers with diagnostics |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | Icons | [`lua/plugins/bufferline.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/bufferline.lua) | Standardized Nerd Font icons for files & buffers |
| [base16-nvim](https://github.com/RRethy/base16-nvim) | Colorscheme | [`lua/plugins/dankcolors.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/dankcolors.lua) | Base16 color palette engine |
| [rose-pine](https://github.com/rose-pine/neovim) | Colorscheme | [`lua/plugins/color.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/color.lua) | Dark, soothing retro theme |
| [supermaven-nvim](https://github.com/supermaven-inc/supermaven-nvim) | AI Code Gen | [`lua/plugins/supermaven.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/supermaven.lua) | Super-fast AI code autocompletion |
| [obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim) | Notes | [`lua/plugins/obsidian.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/obsidian.lua) | Obsidian vault manager and markdown editor |
| [vimtex](https://github.com/lervag/vimtex) | LaTeX | [`lua/plugins/latex.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/latex.lua) | LaTeX editing, compilation, and Zathura viewer |
| [nvim-tmux-navigation](https://github.com/alexghergh/nvim-tmux-navigation) | Navigation | [`lua/plugins/tmux.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/tmux.lua) | Seamless window jumping between Neovim and Tmux |

---

## 1. Package & Tool Management

### [vim.pack](https://neovim.io/doc/user/pack/)
- **Orchestration**: [`lua/pack.lua`](file:///home/anuradhe/.config/nvim/lua/pack.lua)
- **Purpose**: Built-in Neovim plugin manager utilizing Git and the native pack runtime path.
- **Commands**: `:PackStatus`, `:PackUpdate`, `:PackDelete`.

### [mason.nvim](https://github.com/mason-org/mason.nvim)
- **Config**: [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua)
- **Purpose**: Portable package manager to automatically download, install, and manage LSP servers, DAP debuggers, linters, and formatters.
- **Keymaps**: `<leader>cm` opens the Mason package manager interface.

### [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim)
- **Config**: [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua)
- **Purpose**: Bridges `mason.nvim` with `nvim-lspconfig`, making it simple to configure servers installed through Mason.

### [mason-tool-installer.nvim](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim)
- **Config**: [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua)
- **Purpose**: Automatically ensures required external tools (formatters, linters, LSP servers) are installed and kept up-to-date on startup.

---

## 2. LSP & Language Intelligence

### [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- **Config**: [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua)
- **Purpose**: Collection of default configurations for the built-in Neovim LSP client.
- **Key Keymaps**:
  - `gd`: Goto Definition
  - `gD`: Goto Declaration
  - `grr`: Goto References
  - `gri`: Goto Implementation
  - `grt`: Goto Type Definition
  - `grn`: Rename symbol
  - `gra` / `<leader>qa`: Code actions
  - `gO`: Document symbols (Telescope)
  - `gW`: Workspace symbols (Telescope)

### [fidget.nvim](https://github.com/j-hui/fidget.nvim)
- **Config**: [`lua/plugins/lspconfig.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lspconfig.lua)
- **Purpose**: UI indicator in the bottom-right corner for displaying LSP progress, indexing status, and diagnostic messages.

### [lazydev.nvim](https://github.com/folke/lazydev.nvim)
- **Config**: [`lua/plugins/lazydev.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lazydev.lua)
- **Purpose**: Configures LuaLS specifically for editing Neovim configuration files, plugins, and runtime APIs with full autocompletion and type definitions.

---

## 3. Completion & Snippets

### [blink.cmp](https://github.com/saghen/blink.cmp)
- **Config**: [`lua/plugins/blink-cmp.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/blink-cmp.lua)
- **Purpose**: Ultra-fast next-generation completion engine with built-in fuzzy matching, signature help, and command-line completion.
- **Features**: Configured with sources `lazydev`, `lsp`, `path`, `snippets`, and `buffer`.

### [friendly-snippets](https://github.com/rafamadriz/friendly-snippets)
- **Config**: [`lua/plugins/blink-cmp.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/blink-cmp.lua)
- **Purpose**: Community snippet collection covering dozens of languages and frameworks.

---

## 4. Treesitter & Syntax Enhancement

### [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- **Config**: [`lua/plugins/treesitter.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/treesitter.lua)
- **Purpose**: Incremental parsing system for modern syntax highlighting, indenting, and code navigation.
- **Parsers Installed**: Bash, C, Diff, HTML, Lua, Markdown, TypeScript, JavaScript, Python, Go, Rust, and more.

### [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects)
- **Config**: [`lua/plugins/treesitter.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/treesitter.lua)
- **Purpose**: Provides syntax-aware motions and selection objects (functions, classes, blocks, calls).

### [nvim-treesitter-context](https://github.com/nvim-treesitter/nvim-treesitter-context)
- **Config**: [`lua/plugins/treesitter.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/treesitter.lua)
- **Purpose**: Shows the current function/class header pinned to the top of the buffer when scrolling through large blocks.

---

## 5. Formatting & Linting

### [conform.nvim](https://github.com/stevearc/conform.nvim)
- **Config**: [`lua/plugins/conform.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/conform.lua)
- **Purpose**: Fast code formatter runner with fallback to LSP formatting.
- **Configured Formatters**:
  - Lua: `stylua`
  - Python: `black`
  - Web (JS, TS, JSX, TSX, CSS, HTML, JSON, YAML, Markdown, GraphQL): `prettier`
- **Keymaps**: `<leader>f` to format the current buffer.

### [nvim-lint](https://github.com/mfussenegger/nvim-lint)
- **Config**: [`lua/plugins/lint.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/lint.lua)
- **Purpose**: Asynchronous linter complement to LSP.
- **Configured Linters**: `markdownlint-cli2` for Markdown documents.

---

## 6. Debugging (DAP)

### [nvim-dap](https://github.com/mfussenegger/nvim-dap)
- **Config**: [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua)
- **Purpose**: Neovim Debug Adapter Protocol implementation allowing full debugging with breakpoints, step-by-step execution, and thread inspection.
- **Keymaps**:
  - `<F5>`: Start / Continue
  - `<F1>`: Step Into
  - `<F2>`: Step Over
  - `<F3>`: Step Out
  - `<leader>b`: Toggle Breakpoint
  - `<leader>B`: Set Conditional Breakpoint
  - `<F7>`: Toggle Debugger UI

### [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui)
- **Config**: [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua)
- **Purpose**: Visual interface for DAP providing split panels for scopes, stacks, watches, and interactive REPL.

### [nvim-nio](https://github.com/nvim-neotest/nvim-nio)
- **Config**: [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua)
- **Purpose**: Library for asynchronous IO operations used as a dependency for `nvim-dap-ui`.

### [mason-nvim-dap.nvim](https://github.com/jay-babu/mason-nvim-dap.nvim)
- **Config**: [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua)
- **Purpose**: Connects `mason.nvim` with `nvim-dap` for automated installation of debug adapters (such as `delve` for Go).

### [nvim-dap-go](https://github.com/leoluz/nvim-dap-go)
- **Config**: [`lua/plugins/debug.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/debug.lua)
- **Purpose**: Specialized Golang debugger setup configuring Delve for Go tests and binaries.

---

## 7. Search, Fuzzy Finding & Navigation

### [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- **Config**: [`lua/plugins/telescope.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/telescope.lua)
- **Purpose**: Highly extensible fuzzy finder for files, git commits, live grep, buffers, help tags, and keymaps.
- **Keymaps**:
  - `<leader>sf`: Search files
  - `<leader>sg`: Search by grep (live grep)
  - `<leader>sw`: Search current word
  - `<leader>sb`: Search buffers
  - `<leader>sh`: Search help tags
  - `<leader>sk`: Search keymaps
  - `<leader>s.`: Search recent files
  - `<leader>sn`: Search Neovim configuration files

### [telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim)
- **Config**: [`lua/plugins/telescope.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/telescope.lua)
- **Purpose**: C compiled extension for FZF fuzzy matching algorithm with high performance. Automatically built via `PackChanged` hook on install/update.

### [telescope-ui-select.nvim](https://github.com/nvim-telescope/telescope-ui-select.nvim)
- **Config**: [`lua/plugins/telescope.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/telescope.lua)
- **Purpose**: Replaces standard `vim.ui.select` popups with Telescope picker windows.

### [plenary.nvim](https://github.com/nvim-lua/plenary.nvim)
- **Config**: Installed as a dependency across Telescope, Harpoon, Neogit, and Undotree.
- **Purpose**: Standard Lua library providing helper functions for filesystem, async jobs, path manipulation, and testing.

### [harpoon](https://github.com/ThePrimeagen/harpoon) (branch: `harpoon2`)
- **Config**: [`lua/plugins/harpoon.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/harpoon.lua)
- **Purpose**: File navigation bookmarking tool tailored to quickly switch between frequently accessed files.
- **Keymaps**:
  - `<leader>a`: Add file to Harpoon list
  - `<leader>h`: Toggle Harpoon quick menu
  - `<leader>1` - `<leader>9`: Direct jump to Harpoon slot 1 through 9

### [which-key.nvim](https://github.com/folke/which-key.nvim)
- **Config**: [`lua/plugins/which-key.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/which-key.lua)
- **Purpose**: Visual popup showing available keybindings as you type prefixes (`<leader>`, `g`, `c`, `d`, etc.).

### [trouble.nvim](https://github.com/folke/trouble.nvim)
- **Config**: [`lua/plugins/trobule.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/trobule.lua)
- **Purpose**: Clean diagnostics and references explorer pane.
- **Keymaps**:
  - `<leader>qq`: Toggle Trouble workspace diagnostics
  - `<leader>qx`: Toggle Trouble buffer diagnostics
  - `<leader>qs`: Toggle symbols list
  - `<leader>ql`: Toggle LSP definitions/references

---

## 8. Git Integration

### [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- **Config**: [`lua/plugins/gitsigns.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/gitsigns.lua)
- **Purpose**: Adds git signs in the sign column, hunk manipulation, inline blame, and line diffing.
- **Keymaps**:
  - `]c` / `[c`: Jump between git changes
  - `<leader>gh`: Stage hunk
  - `<leader>gr`: Reset hunk
  - `<leader>gS`: Stage buffer
  - `<leader>gp`: Preview hunk
  - `<leader>gb`: Show blame line
  - `<leader>gd`: Diff against index
  - `<leader>tb`: Toggle line blame
  - `<leader>tD`: Toggle show deleted lines

### [neogit](https://github.com/NeogitOrg/neogit)
- **Config**: [`lua/plugins/neogit.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/neogit.lua)
- **Purpose**: Full-featured interactive Git status and commit interface inspired by Magit.
- **Keymaps**: `<leader>gs` opens Neogit status buffer.

### [diffview.nvim](https://github.com/sindrets/diffview.nvim)
- **Config**: [`lua/plugins/neogit.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/neogit.lua)
- **Purpose**: Tabpage interface for cycling through Git diffs and conducting side-by-side code reviews.

---

## 9. File Explorer & Undo Management

### [oil.nvim](https://github.com/stevearc/oil.nvim)
- **Config**: [`lua/plugins/oil.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/oil.lua)
- **Purpose**: File explorer allowing file renaming, creating, deleting, and moving like ordinary Neovim text buffer edits.
- **Keymaps**:
  - `-`: Open parent directory in Oil
  - `<leader>e`: Open file explorer (Oil)

### [undotree](https://github.com/jiaoshijie/undotree)
- **Config**: [`lua/plugins/undootree.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/undootree.lua)
- **Purpose**: Visual tree showing the undo and redo branching history.
- **Keymaps**: `<leader>u` to toggle Undotree.

---

## 10. UI, Status & Themes

### [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
- **Config**: [`lua/plugins/bufferline.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/bufferline.lua)
- **Purpose**: Top buffer bar displaying open buffers, diagnostics indicators, and close icons.
- **Keymaps**:
  - `<M-1>` through `<M-9>`: Switch to buffer 1-9
  - `<M-d>`: Delete current buffer
  - `<M-n>`: Next buffer
  - `<M-m>`: Previous buffer

### [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons)
- **Config**: [`lua/plugins/bufferline.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/bufferline.lua)
- **Purpose**: Nerd Font icons for buffer tabs, filetypes, and extensions.

### Colorschemes & Palettes
- **[base16-nvim](https://github.com/RRethy/base16-nvim)** ([`lua/plugins/dankcolors.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/dankcolors.lua)): Base16 theme engine with custom dark color definitions and live file watcher reload.
- **[rose-pine](https://github.com/rose-pine/neovim)** ([`lua/plugins/color.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/color.lua)): Clean, minimal, low-contrast pastel theme (`base16-rose-pine`).

---

## 11. AI Assistance

### [supermaven-nvim](https://github.com/supermaven-inc/supermaven-nvim)
- **Config**: [`lua/plugins/supermaven.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/supermaven.lua)
- **Purpose**: Extremely fast AI inline code completion and suggestions engine.

---

## 12. Notes & LaTeX

### [obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim)
- **Config**: [`lua/plugins/obsidian.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/obsidian.lua)
- **Purpose**: Integrates Obsidian vaults directly inside Neovim, supporting daily notes, templates, and note search.
- **Keymaps**:
  - `<leader>nd`: Obsidian daily note / template creation
  - `<leader>nt`: Obsidian today's note
  - `<leader>ns`: Search Obsidian notes
  - `<leader>nn`: Create new note
  - `<leader>no`: Open note in Obsidian application

### [vimtex](https://github.com/lervag/vimtex)
- **Config**: [`lua/plugins/latex.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/latex.lua)
- **Purpose**: Comprehensive environment for writing and compiling LaTeX documents with live sync using the Zathura PDF viewer.

---

## 13. Terminal & Multiplexing

### [nvim-tmux-navigation](https://github.com/alexghergh/nvim-tmux-navigation)
- **Config**: [`lua/plugins/tmux.lua`](file:///home/anuradhe/.config/nvim/lua/plugins/tmux.lua)
- **Purpose**: Seamless pane navigation between Neovim splits and Tmux windows with uniform shortcut keys.
- **Keymaps**:
  - `<C-h>`: Navigate Left
  - `<C-j>`: Navigate Down
  - `<C-k>`: Navigate Up
  - `<C-l>`: Navigate Right
  - `<C-\>`: Last active split
  - `<C-Space>`: Next pane
