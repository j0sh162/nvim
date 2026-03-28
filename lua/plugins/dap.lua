local ok, dap = pcall(require, "dap")
local ok2, dapui = pcall(require, "dapui")
if not (ok and ok2) then return end

dapui.setup()

-- Auto open/close DAP UI
dap.listeners.after.event_initialized["dapui_config"] = function()
	dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
	dapui.close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
	dapui.close()
end

-- nvim-dap-python setup
local ok3, dap_python = pcall(require, "dap-python")
if ok3 then
	dap_python.setup("python3")
end

-- DAP keybindings
vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, { desc = 'Toggle breakpoint' })
vim.keymap.set('n', '<leader>dc', dap.continue, { desc = 'Continue/Start debugging' })
vim.keymap.set('n', '<leader>di', dap.step_into, { desc = 'Step into' })
vim.keymap.set('n', '<leader>do', dap.step_over, { desc = 'Step over' })
vim.keymap.set('n', '<leader>dO', dap.step_out, { desc = 'Step out' })
vim.keymap.set('n', '<leader>dr', dap.repl.open, { desc = 'Open REPL' })
vim.keymap.set('n', '<leader>dt', dapui.toggle, { desc = 'Toggle DAP UI' })
