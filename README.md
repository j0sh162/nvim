# Neovim Configuration

Modular Neovim configuration for Python development.

## Structure

```
~/.config/nvim/
├── init.lua                  # Main entry point
├── lua/
│   ├── config/
│   │   ├── options.lua      # General vim settings
│   │   └── keymaps.lua      # General keymaps
│   └── plugins/
│       ├── init.lua         # Plugin list
│       ├── telescope.lua    # Telescope fuzzy finder
│       ├── lualine.lua      # Statusline
│       ├── oil.lua          # File manager
│       ├── mini-pairs.lua   # Auto-close brackets
│       ├── cmp.lua          # Auto-completion
│       ├── treesitter.lua   # Syntax highlighting & textobjects
│       ├── conform.lua      # Code formatting
│       ├── lsp.lua          # LSP configuration
│       ├── gitsigns.lua     # Git integration
│       └── dap.lua          # Debugging
├── KEYBINDS.md              # Keybinding reference
└── README.md                # This file
```

## How to Edit

- **Add/remove plugins**: Edit `lua/plugins/init.lua`
- **Modify plugin settings**: Edit the corresponding file in `lua/plugins/`
- **Change vim options**: Edit `lua/config/options.lua`
- **Add general keymaps**: Edit `lua/config/keymaps.lua`
- **Plugin-specific keymaps**: Keep them in the plugin's own file (e.g., LSP keymaps in `lua/plugins/lsp.lua`)

## Installing Dependencies

See [KEYBINDS.md](KEYBINDS.md) for the list of required external tools (language servers, formatters, etc.).

## Quick Reference

- Leader key: `<Space>`
- See [KEYBINDS.md](KEYBINDS.md) for complete keybinding reference
