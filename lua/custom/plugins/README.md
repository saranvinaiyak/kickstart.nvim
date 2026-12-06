# Custom plugins

Personal plugins live here, one file per plugin. `init.lua` in this directory
auto-requires every `*.lua` file (no manual `require` needed), so non-Lua files
like this README are ignored. Plugins are installed with `vim.pack.add`.

## Installed plugins

| File | Plugin | Purpose |
|---|---|---|
| `devicons.lua` | [nvim-tree/nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | File-type icons (neo-tree, telescope, barbar) |
| `init.lua` | [wr9dg17/essential-term.nvim](https://github.com/wr9dg17/essential-term.nvim) (+ nui.nvim) | Multi-session terminal |
| `dashboard.lua` | [nvimdev/dashboard-nvim](https://github.com/nvimdev/dashboard-nvim) | Startup screen (hyper theme) |
| `barbar.lua` | [romgrk/barbar.nvim](https://github.com/romgrk/barbar.nvim) (pinned `^1.0.0`) | Tabline with reorderable, clickable buffer tabs |

## Keymaps

`<leader>` is `<Space>`.

### barbar.nvim (`barbar.lua`)

| Key | Command | Action |
|---|---|---|
| `<A-,>` / `<A-.>` | BufferPrevious / BufferNext | Previous / next buffer |
| `<A-<>` / `<A->>` | BufferMovePrevious / BufferMoveNext | Reorder tab left / right |
| `<A-1>` … `<A-9>` | BufferGoto N | Go to buffer in position N |
| `<A-0>` | BufferLast | Go to last buffer |
| `<A-p>` | BufferPin | Pin / unpin buffer |
| `<A-c>` | BufferClose | Close buffer (keeps window layout) |
| `<C-p>` | BufferPick | Jump-to-buffer mode (type the shown letter) |
| `<C-S-p>` | BufferPickDelete | Pick a buffer to close |
| `<leader>bb` | BufferOrderByBufferNumber | Sort by buffer number |
| `<leader>bn` | BufferOrderByName | Sort by name |
| `<leader>bd` | BufferOrderByDirectory | Sort by directory |
| `<leader>bl` | BufferOrderByLanguage | Sort by language |
| `<leader>bw` | BufferOrderByWindowNumber | Sort by window number |

Commands without a key: `:BufferGotoPinned`, `:BufferGotoUnpinned`, `:BufferWipeout`,
`:BufferRestore`, `:BufferCloseAllButCurrent`, `:BufferCloseAllButPinned`,
`:BufferCloseAllButCurrentOrPinned`, `:BufferCloseBuffersLeft`, `:BufferCloseBuffersRight`.

### dashboard-nvim (`dashboard.lua`)

Shows when nvim starts with no file. Shortcuts are buffer-local to the dashboard;
recent projects/files get auto-assigned letters. `j`/`k` move between entries.

| Key | Action |
|---|---|
| `n` | New file |
| `f` | Find file (Telescope) |
| `w` | Grep text (Telescope) |
| `c` | Open config |
| `u` | Update plugins |
| `q` | Quit |
| `<CR>` | Open the entry under the cursor (project or recent file) |
| `<leader>ba` | Reopen the dashboard (`:Dashboard`) |

The header ("Hi Saran") is set in `dashboard.lua`. Lines are padded to equal width so the
art stays aligned, and the `dashboard` filetype is excluded from indent-blankline.

### essential-term.nvim (`init.lua`)

| Key | Mode | Action |
|---|---|---|
| `<C-\>` | n, t | Toggle terminal |
| `<leader>tt` | n | Toggle terminal |
| `<leader>tn` | n | New terminal session |
| `<leader>tx` | n | Close terminal session |
| `<leader>tr` | n | Rename terminal session |
| `<leader>t1` … `<leader>t3` | n | Go to terminal session 1-3 |
| `<C-h>` / `<C-l>` | t | Previous / next terminal session |

## Notes

- **Alt keys**: the terminal must send Alt as Esc+ (iTerm: Profiles > Keys > "Esc+"). Some terminals or window managers swallow `<A-,>` and similar.
- **Nerd Font** is required for icons (`vim.g.have_nerd_font = true`).
- **Mouse** is enabled in `init.lua`, so tabs are clickable (left-click go, middle-click close).
- `<C-p>` shadows the built-in "previous line" motion (same as `k`).
- `<leader>b` is registered as a which-key group in the root `init.lua`.
- Update plugins with `:lua vim.pack.update()`; remove with `:lua vim.pack.del({ 'barbar.nvim' })` and delete the file.

## Adding a plugin

1. Create `lua/custom/plugins/<name>.lua` with `vim.pack.add { ... }` and setup.
2. Add a row to the plugin table and its keymaps above.
3. Check for conflicts with `:map <key>` and add a which-key group if you use a new `<leader>` prefix.
