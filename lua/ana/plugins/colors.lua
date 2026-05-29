return 
{
	{
		"rebelot/kanagawa.nvim",
		priority = 1000,
		config = function()
			require("kanagawa").setup({
				transparent = false,
				theme = "lotus",
			})
			vim.cmd("colorscheme kanagawa")
		end,

	},

}
