return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
    	main = "nvim-treesitter.config",
        opts = {
		ensure_installed = { "c", "cpp", "cmake", "make", "python", "lua" },
                highlight = { enable = true },
                indent = { enable = true },
        },
    },
}
