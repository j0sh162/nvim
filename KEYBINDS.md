# Neovim Keybindings Cheat Sheet

Leader key: `<Space>`

## Which-Key

Press `<Space>` and wait a moment - which-key will show you all available keybindings that start with the leader key. This makes discovering and remembering keybindings much easier!

Key groups:
- `<Space>s` - [S]earch operations (Telescope)
- `<Space>d` - [D]ebug operations (DAP)
- `<Space>h` - Git [H]unk operations (Gitsigns)

## General Navigation

| Keybinding | Description |
|------------|-------------|
| `<Esc>` | **Clear search highlights** - Remove search highlighting |
| `<C-h>` | **Focus left window** - Move to left split |
| `<C-l>` | **Focus right window** - Move to right split |
| `<C-j>` | **Focus lower window** - Move to bottom split |
| `<C-k>` | **Focus upper window** - Move to top split |
| `<Esc><Esc>` | **Exit terminal mode** - Return to normal mode (in terminal) |
| `<Space>w` | **Write/save file** - Save current file |

## File & Search Operations (Telescope)

| Keybinding | Description |
|------------|-------------|
| `<Space>sh` | **Search help** - Search Neovim help documentation |
| `<Space>sk` | **Search keymaps** - Find keybindings |
| `<Space>sf` | **Search files** - Fuzzy find files in project |
| `<Space>ss` | **Search select telescope** - Select Telescope builtin |
| `<Space>sw` | **Search current word** - Search for word under cursor |
| `<Space>sg` | **Search by grep** - Live grep across all files |
| `<Space>sd` | **Search diagnostics** - Search LSP diagnostics |
| `<Space>sr` | **Search resume** - Resume last search |
| `<Space>s.` | **Search recent files** - Find recently opened files |
| `<Space><Space>` | **Find existing buffers** - Switch between open buffers |
| `<Space>/` | **Fuzzy search in buffer** - Search within current file |
| `<Space>s/` | **Search in open files** - Live grep in open files only |
| `<Space>sn` | **Search neovim files** - Search in Neovim config |

### Inside Telescope
- `<CR>` - Select item
- `<C-j>` / `<C-k>` - Navigate down/up
- `<C-n>` / `<C-p>` - Navigate down/up (alternative)
- `<Esc>` or `<C-c>` - Close telescope
- `<Tab>` / `<S-Tab>` - Mark/unmark (multi-select)
- `<C-q>` - Send to quickfix list
- `<C-u>` / `<C-d>` - Scroll preview up/down

## LSP (Language Server Protocol)

### Navigation
| Keybinding | Description |
|------------|-------------|
| `grd` | **Goto definition** - Jump to where symbol is defined |
| `grD` | **Goto declaration** - Jump to declaration |
| `grr` | **Goto references** - Show all references to symbol |
| `gri` | **Goto implementation** - Jump to implementation |
| `grt` | **Goto type definition** - Jump to type definition |
| `gO` | **Document symbols** - Show document symbols via Telescope |

### Documentation
| Keybinding | Description |
|------------|-------------|
| `K` | **Hover info** - Show documentation for symbol under cursor |

### Code Editing
| Keybinding | Description |
|------------|-------------|
| `grn` | **Rename symbol** - Rename symbol across entire project |
| `gra` | **Code action** - Show available code actions/quick fixes |
| `<Space>f` | **Format buffer** - Format current file |

## Diagnostics (Errors/Warnings)

| Keybinding | Description |
|------------|-------------|
| `[d` | **Previous diagnostic** - Jump to previous error/warning |
| `]d` | **Next diagnostic** - Jump to next error/warning |
| `<Space>q` | **Diagnostic quickfix list** - Open diagnostics in quickfix |

## Git (Gitsigns)

### Navigation
| Keybinding | Description |
|------------|-------------|
| `]c` | **Next hunk** - Jump to next git change |
| `[c` | **Previous hunk** - Jump to previous git change |

### Actions
| Keybinding | Description |
|------------|-------------|
| `<Space>hs` | **Stage hunk** - Stage current git hunk |
| `<Space>hr` | **Reset hunk** - Discard changes in current hunk |
| `<Space>hu` | **Undo stage hunk** - Unstage previously staged hunk |
| `<Space>hp` | **Preview hunk** - Preview git changes in float |
| `<Space>hb` | **Blame line** - Show git blame for current line |

## Debugging (DAP)

| Keybinding | Description |
|------------|-------------|
| `<Space>db` | **Toggle breakpoint** - Add/remove breakpoint at current line |
| `<Space>dc` | **Continue/Start** - Start debugging or continue to next breakpoint |
| `<Space>di` | **Step into** - Step into function |
| `<Space>do` | **Step over** - Step over current line |
| `<Space>dO` | **Step out** - Step out of current function |
| `<Space>dr` | **Open REPL** - Open debug REPL |
| `<Space>dt` | **Toggle DAP UI** - Show/hide debug interface |

## Auto-completion (nvim-cmp)

Active when completion menu is visible:

| Keybinding | Description |
|------------|-------------|
| `<Tab>` | **Next item** - Select next completion item |
| `<Shift-Tab>` | **Previous item** - Select previous completion item |
| `<CR>` | **Confirm** - Accept selected completion |
| `<C-Space>` | **Trigger completion** - Manually trigger completion menu |
| `<C-e>` | **Abort** - Close completion menu |
| `<C-b>` | **Scroll docs up** - Scroll documentation up |
| `<C-f>` | **Scroll docs down** - Scroll documentation down |

## File Manager (Oil)

| Keybinding | Description |
|------------|-------------|
| `:Oil` | **Open oil** - Open file manager in current directory |
| `-` | **Parent directory** - Go up one directory (in oil) |
| `<CR>` | **Open** - Open file/directory (in oil) |
| `<C-p>` | **Toggle preview** - Toggle file preview window (in oil) |
| `g?` | **Show help** - Show oil help (in oil) |

## General Neovim

| Keybinding | Description |
|------------|-------------|
| `gcc` | **Toggle comment line** - Comment/uncomment current line |
| `gc` + motion | **Comment motion** - Comment with motion (e.g., `gc3j`) |
| `gc` (visual) | **Toggle comment selection** - Comment/uncomment selection |

## Treesitter Incremental Selection

| Keybinding | Description |
|------------|-------------|
| `<CR>` | **Init/expand selection** - Start selection or expand to parent node |
| `<Shift-CR>` | **Scope incremental** - Expand selection to scope |
| `<BS>` | **Node decremental** - Shrink selection to child node |

## Moving Text (vim-move)

### Normal Mode
| Keybinding | Description |
|------------|-------------|
| `<A-k>` | **Move line up** - Move current line up |
| `<A-j>` | **Move line down** - Move current line down |
| `<A-h>` | **Move character left** - Move character under cursor left |
| `<A-l>` | **Move character right** - Move character under cursor right |

### Visual Mode
| Keybinding | Description |
|------------|-------------|
| `<A-k>` | **Move selection up** - Move selected text up |
| `<A-j>` | **Move selection down** - Move selected text down |
| `<A-h>` | **Move selection left** - Shift selected text left |
| `<A-l>` | **Move selection right** - Shift selected text right |

Note: `<A-x>` means Alt+x (Option+x on macOS)

## UI Features

### Statusline (Lualine)
The bottom statusline automatically displays:
- **Left side:** Mode (color-coded), Git branch, Diff stats, Diagnostics count, Filename
- **Right side:** Encoding, File format, Filetype, Progress, Line:column position

### Transparency
- Background is transparent to use your terminal's opacity setting
- Floating windows have slight transparency (4%)

### Borders
- LSP hover windows, signature help, and diagnostics have single-line borders
- Completion menu has bordered windows

## Installed Plugins

- **which-key** - Shows available keybindings in a popup when you press leader or other prefix keys
- **Telescope** - Fuzzy finder for files, grep, help, buffers
- **LSP** (lua_ls, pyright) - Language server support for Lua and Python with semantic tokens
- **nvim-cmp** - Auto-completion with LSP, buffer, and path sources
- **Treesitter** - Advanced syntax highlighting with incremental selection
- **Conform.nvim** - Auto-formatting on save (Black, isort for Python; stylua for Lua)
- **Gitsigns** - Git integration with inline diffs and hunks
- **nvim-dap** - Debugging support with DAP UI
- **Oil.nvim** - File manager that edits directories like buffers
- **Lualine** - Beautiful statusline
- **mini.pairs** - Auto-close brackets and quotes

## Notes

- **LSP features require language servers to be installed:**
  - Lua: `brew install lua-language-server`
  - Python: `brew install pyright` or `pip install pyright`

- **Formatting requires formatters to be installed:**
  - Python: `pip install black isort`
  - Lua: `brew install stylua`

- **Debugging requires debugpy:**
  - Python: `pip install debugpy`

- **Auto-pairs:** Brackets, quotes, and parentheses are automatically closed by mini.pairs
