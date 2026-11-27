# Neovim config

- Tested with Neovim 0.12.6.
- Run mise install to install the pinned Tree-sitter CLI.
- Start Neovim to bootstrap lazy.nvim and install plugins.
- Install language parsers using:
   ```vim
     :TSInstall svelte javascript typescript tsx html css json c lua
   ```
- Use :Lazy update for plugin updates and :Lazy restore to restore plugin versions from the lockfile.
- Treesitter parsers and Mason tools are not pinned by lazy-lock.json.

## Keyboard shortcuts

`<leader>` is **Space**. Unless otherwise stated, shortcuts are used
in Normal mode. Sequences are typed in order: `<C-w>d` means
press Ctrl-w, release, then press d.

### Language intelligence and diagnostics

These use Neovim's built-in LSP support. A language server must be
attached and support the requested operation. They work in TypeScript
and other supported languages.

| Keys | Action |
| --- | --- |
| `<C-w>d` | Show diagnostics for the current line in a popup |
| `]d` / `[d` | Jump to the next / previous diagnostic |
| `K` (Shift-k) | Show types, documentation, and other hover information |
| `K` again | Enter the hover window to scroll or interact with it |
| `grr` | Find references to the symbol under the cursor |
| `grn` | Rename the symbol and its references |
| `gra` | Show available code actions, such as suggested fixes |
| `gri` | Go to implementations |
| `grt` | Go to the type definition |
| `<C-]>` | Go to the definition using LSP's tag integration |
| `<C-t>` | Return from a definition jump using the tag stack |
| `gO` | List symbols in the current document |
| `<C-s>` in Insert mode | Show function signature / parameter help |
| `<C-x><C-o>` in Insert mode | Trigger LSP completion |

**Harpoon override:** this config maps Normal-mode `<C-t>` to Harpoon
file 2, replacing the default tag-stack return shortcut. Use `:pop`
to return from a definition jump instead.

`grr` is symbol-aware: it finds uses of the same variable, function,
or type. Project text search finds matching text regardless of meaning.

### Commenting — built into Neovim

| Keys | Action |
| --- | --- |
| `gcc` | Toggle commenting on the current line |
| `3gcc` | Toggle commenting on three lines |
| `gc` in Visual mode | Toggle commenting on the selected lines |
| `gcip` | Toggle commenting on the current paragraph |

### Files and project search

| Keys | Action |
| --- | --- |
| `<leader>pf` | Find files with Telescope |
| `<C-p>` | Find Git-tracked files with Telescope |
| `<leader>pg` | Search project text interactively |
| `<leader>ps` | Prompt for a text search, then show matches |
| `<leader>pv` | Open Neovim's built-in file explorer |
| `<C-c>` | Toggle NERDTree |
| `<C-f>` | Locate the current file in NERDTree |

Project grep searches require `ripgrep` (`rg`).

### Harpoon

| Keys | Action |
| --- | --- |
| `<leader>a` | Add the current file to the Harpoon list |
| `<C-e>` | Toggle the Harpoon menu |
| `<C-h>` | Jump to Harpoon file 1 |
| `<C-t>` | Jump to Harpoon file 2 |
| `<C-n>` | Jump to Harpoon file 3 |
| `<C-s>` | Jump to Harpoon file 4 |

### Editing, saving, and formatting

| Keys | Action |
| --- | --- |
| `<leader>w` | Save the current file |
| `<leader>f` | Format the current buffer with Conform |
| `J` / `K` in Visual mode | Move selected lines down / up and reindent |
| `J` in Normal mode | Join the next line while preserving cursor position |
| `<leader>p` in Visual mode | Paste over a selection without replacing the yank register |
| `<leader>y{motion}` | Copy to the system clipboard |
| `<leader>y` in Visual mode | Copy the selection to the system clipboard |
| `<leader>Y` | Copy from the cursor to the end of the line to the system clipboard |
| `<leader>d{motion}` | Delete without changing the yank register |
| `<leader>d` in Visual mode | Delete the selection without changing the yank register |
| `<C-d>` / `<C-u>` | Scroll half a page down / up and centre the cursor |
| `n` / `N` | Next / previous search match, centred and with folds opened |

Formatting is manual, not automatic on save. Web files and Markdown
use Prettier; it must be installed and available. Other filetypes can
fall back to an attached LSP formatter.

### Windows and search results

| Keys / command | Action |
| --- | --- |
| `<C-w>h/j/k/l` | Move between windows |
| `<C-w>v` | Split vertically |
| `<C-w>s` | Split horizontally |
| `<C-w>c` | Close the current window |
| `:copen` | Open the quickfix list, such as LSP reference results |
| `:cnext` / `:cprev` | Next / previous quickfix result |
| `<C-o>` / `<C-i>` | Back / forward through the jump list |

### Maintenance and troubleshooting

| Command | Action |
| --- | --- |
| `:Lazy` | Open the plugin manager |
| `:Lazy update` | Update plugins and the lockfile |
| `:Lazy restore` | Restore plugin versions from the lockfile |
| `:Lazy clean` | Review and remove unused plugins |
| `:Mason` | Manage language servers and other development tools |
| `:checkhealth vim.lsp` | Check LSP configuration and attached servers |
| `:ConformInfo` | Inspect formatter availability and configuration |
| `:Goyo` | Toggle distraction-free editing with Limelight |
| `:verbose nmap grr` | Inspect a mapping and where it was defined |
| `:help commenting` | Read the built-in commenting documentation |
| `:help lsp-defaults` | Read the built-in LSP defaults |

## Plugins

### Lazy.nvim

https://github.com/folke/lazy.nvim

### Telescope 

https://github.com/nvim-telescope/telescope.nvim

### Monokai Pro colour scheme

https://github.com/loctvl842/monokai-pro.nvim

### nvim-lspconfig

A collection of LSP server configurations for the Nvim LSP client.

https://github.com/neovim/nvim-lspconfig

### Mason

Manage external editor tooling such as LSP servers, DAP servers, linters, and formatters through a single interface.

https://github.com/mason-org/mason.nvim

### Mason-lspconfig

(i) automatically install, and (ii) automatically enable (vim.lsp.enable()) installed servers

https://github.com/mason-org/mason-lspconfig.nvim

### Treesitter

https://github.com/nvim-treesitter/nvim-treesitter

### Copilot

https://github.com/github/copilot.vim

### Goyo

https://github.com/junegunn/goyo.vim

### Limelight

https://github.com/junegunn/limelight.vim

### Nerdtree

https://github.com/preservim/nerdtree

### Harpoon 2

https://github.com/ThePrimeagen/harpoon/tree/harpoon2

### Conform.nvim

https://github.com/stevearc/conform.nvim
