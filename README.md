# neovim config

How to set up: 

```sh
git clone git@github.com:Frixxie/nvim-config.git .config/nvim
```

## keymaps

Leader key: `<Space>`

### lsp

- `gD` declaration
- `<leader>d` definition
- `<leader>i` implementation
- `K` hover
- `<leader>k` signature help
- `<leader>rn` rename
- `<leader>ca` code actions
- `<leader>r` references
- `<leader>f` format
- `<leader>th` toggle inlay hints
- `<leader>wa` / `<leader>wr` / `<leader>wl` add / remove / list workspace folders

### diagnostics

- `[d` previous diagnostic
- `]d` next diagnostic
- `<leader>e` diagnostic float
- `<leader>q` diagnostics to quickfix

### navigation and tools

- `<leader>p` find files (`FzfLua files`)
- `<leader>fg` grep (`FzfLua grep`)
- `<leader>fgl` live grep (`FzfLua live_grep`)
- `<leader>o` file explorer (`Oil`)
- `<leader>u` toggle `Undotree`
- `<leader>co` / `<leader>cn` / `<leader>cp` open quickfix / next / previous

### editing

- `<leader>w` save
- `<CR>` / `<leader>n` clear search highlight
- `<leader>r<space>` trim trailing whitespace
- `<C-c>` (visual) copy to system clipboard
- `<Esc><Esc>` (terminal) leave terminal mode

### copilot

- `<leader>ce` toggle Copilot
- `<C-l>` (insert) accept inline completion
