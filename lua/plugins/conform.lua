local ok, conform = pcall(require, "conform")
if not ok then return end

conform.setup({
	formatters_by_ft = {
		python = { "isort", "black" },
		lua = { "stylua" },
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_fallback = true,
	},
})
