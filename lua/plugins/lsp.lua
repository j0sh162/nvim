-- Configure LSP servers
vim.lsp.config("lua_ls", {})
vim.lsp.config("zls", {})
vim.lsp.config("ols", {})
vim.lsp.config("tinymist", {
	cmd = { "tinymist" },
	root_markers = { ".git", "main.typ" },
	settings = {
		exportPdf = "onSave",
		formatterMode = "typstyle",
	},
})

vim.lsp.config("pyright", {
	cmd = { "pyright-langserver", "--stdio" },
	root_markers = { "pyproject.toml", "setup.py", ".git" },
	settings = {
		python = {
			analysis = {
				typeCheckingMode = "basic", -- Turn off type checking entirely
				autoSearchPaths = true,
				diagnosticMode = "workspace",
				useLibraryCodeForTypes = true,
				autoImportCompletions = true,
			},
		},
	},
	capabilities = {
		semanticTokensProvider = {
			full = true,
			legend = {
				tokenTypes = {
					"namespace",
					"type",
					"class",
					"enum",
					"interface",
					"struct",
					"typeParameter",
					"parameter",
					"variable",
					"property",
					"enumMember",
					"event",
					"function",
					"method",
					"macro",
					"keyword",
					"modifier",
					"comment",
					"string",
					"number",
					"regexp",
					"operator",
				},
				tokenModifiers = {
					"declaration",
					"definition",
					"readonly",
					"static",
					"deprecated",
					"abstract",
					"async",
					"modification",
					"documentation",
					"defaultLibrary",
				},
			},
		},
	},
})

-- Enable LSP servers
vim.lsp.enable({ "ols", "lua_ls", "pyright", "tinymist", "zls" })

-- Add borders to LSP hover and signature help windows
vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, {
	border = "single",
})
vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers.signature_help, {
	border = "single",
})

vim.diagnostic.config({
	float = { border = "single" },
	virtual_text = {
		prefix = "●",
		spacing = 4,
	},
	signs = true,
	underline = true,
})

-- LSP keybindings (kickstart.nvim style)
vim.keymap.set("n", "grd", vim.lsp.buf.definition, { desc = "Goto definition" })
vim.keymap.set("n", "grD", vim.lsp.buf.declaration, { desc = "Goto declaration" })
vim.keymap.set("n", "grr", vim.lsp.buf.references, { desc = "Goto references" })
vim.keymap.set("n", "gri", vim.lsp.buf.implementation, { desc = "Goto implementation" })
vim.keymap.set("n", "grt", vim.lsp.buf.type_definition, { desc = "Goto type definition" })
vim.keymap.set("n", "grn", vim.lsp.buf.rename, { desc = "Rename symbol" })
vim.keymap.set("n", "gra", vim.lsp.buf.code_action, { desc = "Code action" })
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Show hover info" })
vim.keymap.set("n", "gO", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Document symbols" })
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { desc = "Format buffer" })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
