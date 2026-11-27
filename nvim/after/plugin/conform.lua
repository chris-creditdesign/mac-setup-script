require("conform").setup({
	formatters_by_ft = {
		javascript = { "prettier", lsp_format = "never" },
		javascriptreact = { "prettier", lsp_format = "never" },
		typescript = { "prettier", lsp_format = "never" },
		typescriptreact = { "prettier", lsp_format = "never" },
		svelte = { "prettier", lsp_format = "never" },
		html = { "prettier", lsp_format = "never" },
		css = { "prettier", lsp_format = "never" },
		scss = { "prettier", lsp_format = "never" },
		less = { "prettier", lsp_format = "never" },
		json = { "prettier", lsp_format = "never" },
		jsonc = { "prettier", lsp_format = "never" },
		yaml = { "prettier", lsp_format = "never" },
		markdown = { "prettier", lsp_format = "never" },
	},

	default_format_opts = {
		lsp_format = "fallback",
	},
})
