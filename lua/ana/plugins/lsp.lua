return {
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = { "clangd", "neocmake" },
            })

            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            vim.lsp.config("clangd",   { capabilities = capabilities })
            vim.lsp.config("neocmake", { capabilities = capabilities })

            vim.lsp.enable({ "clangd", "neocmake" })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local opts = { buffer = args.buf }
                    vim.keymap.set("n", "gd",          vim.lsp.buf.definition,   opts)
                    vim.keymap.set("n", "K",            vim.lsp.buf.hover,        opts)
                    vim.keymap.set("n", "<leader>rn",   vim.lsp.buf.rename,       opts)
                    vim.keymap.set("n", "<leader>ca",   vim.lsp.buf.code_action,  opts)
                    vim.keymap.set("n", "[d",           vim.diagnostic.goto_prev, opts)
                    vim.keymap.set("n", "]d",           vim.diagnostic.goto_next, opts)
                end,
            })
        end,
    },
}
