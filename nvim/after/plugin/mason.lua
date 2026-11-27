require("mason").setup()

require("mason-lspconfig").setup({
	ensure_installed = {
		"ts_ls",
		"svelte",
		"html",
		"cssls",
		"jsonls",
		"lua_ls",
		"eslint",
		"pyright",
	},

	automatic_enable = true,
})
