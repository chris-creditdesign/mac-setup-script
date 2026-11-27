-- Install lazy.nvim if it is missing.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	local output = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})

	if vim.v.shell_error ~= 0 then
		error("Failed to install lazy.nvim:\n" .. output)
	end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = {
		{
			"nvim-telescope/telescope.nvim",
			tag = "v0.2.2",
			dependencies = {
				"nvim-lua/plenary.nvim",
			},
		},

		{
			"loctvl842/monokai-pro.nvim",
			priority = 1000,
		},

		{
			"nvim-treesitter/nvim-treesitter",
			branch = "main",
			lazy = false,
			build = ":TSUpdate",
		},

		{
			"ThePrimeagen/harpoon",
			branch = "harpoon2",
			dependencies = {
				"nvim-lua/plenary.nvim",
			},
		},

		"neovim/nvim-lspconfig",

		"mason-org/mason.nvim",

		{
			"mason-org/mason-lspconfig.nvim",
			dependencies = {
				"mason-org/mason.nvim",
				"neovim/nvim-lspconfig",
			},
		},

		"preservim/nerdtree",
		"github/copilot.vim",
		"junegunn/goyo.vim",
		"junegunn/limelight.vim",
		"numToStr/Comment.nvim",
		"stevearc/conform.nvim"
	},

	-- Preserve the current startup-loading behaviour.
	defaults = {
		lazy = false,
	},

	install = {
		colorscheme = { "habamax" },
	},

	-- Check for updates manually for now.
	checker = {
		enabled = false,
	},
})
