return 
{
	{
		"rebelot/kanagawa.nvim",
		priority = 1000,
		opts = {
			transparent = true,
			theme = "wave",
		},

		config = function()
			vim.cmd("colorscheme kanagawa")
		end,
	},
}
