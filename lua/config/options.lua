-- General settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.o.swapfile = false
vim.opt.clipboard = "unnamedplus"
vim.o.wrap = false
-- UI settings
vim.opt.termguicolors = true
vim.o.background = "dark"
vim.opt.winblend = 4
vim.opt.pumblend = 4

-- Make background transparent to use terminal opacity
-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
