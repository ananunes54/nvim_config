return {
    "nvim-treesitter/nvim-treesitter",
    -- O INIT: Roda antes. Diz para o Neovim usar a sua inteligência nativa para colorir
    init = function()
        vim.api.nvim_create_autocmd('FileType', {
            callback = function()
                pcall(vim.treesitter.start)
            end,
        })
    end,

    -- O CONFIG: Roda depois. Configura e baixa os parsers do plugin
    config = function()
        require('nvim-treesitter').setup()
        require('nvim-treesitter').install({
            "c", "cpp", "glsl", "lua", "vim", "cmake"
        })
    end,
}
