return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 2000,
		lazy = false,
	},

	{
		"marko-cerovac/material.nvim",
	},
	{ "rebelot/kanagawa.nvim" },

	{ "EdenEast/nightfox.nvim" },

	{
		"neanias/everforest-nvim",
		version = false,
		lazy = false,
		priority = 1000, -- make sure to load this before all the other start plugins
	},

	{ "ellisonleao/gruvbox.nvim", priority = 1000, config = true, opts = {} },
}
