require("nvim-treesitter").setup({})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
	pattern = {
		"svelte",
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
		"html",
		"css",
		"json",
		"c",
		"lua",
	},
	callback = function()
		vim.treesitter.start()
	end,
})
