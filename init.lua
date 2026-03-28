-- Set leader key before anything else
vim.g.mapleader = " "

-- Load configuration modules
require("config.options")
require("plugins.init")

-- Load plugin configurations
require("plugins.which-key")
require("plugins.telescope")
require("plugins.lualine")
require("plugins.oil")
-- require('plugins.mini-pairs')
require("plugins.cmp")
require("plugins.conform")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.gitsigns")
require("plugins.dap")
-- require('plugins.copilot')
require("plugins.typst-preview")
-- require("plugins.gruvbox")
require("plugins.ayu")

require("plugins.mason")
-- Load keymaps last
require("config.keymaps")
