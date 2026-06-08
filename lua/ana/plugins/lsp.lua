return {
    "williamboman/mason.nvim",
    dependencies = {
        "williamboman/mason-lspconfig.nvim",
    },

    config = function()
        require("mason").setup()
        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls"
            },
            automatic_installation = true,
        })
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(event)
                local map = function(keys, func, desc)
                    vim.keymap.set("n", keys, func, {
                        buffer = event.buf,
                        desc = "LSP: " .. desc,
                    })
                end

                -- Navegação
                map("gd",  vim.lsp.buf.definition,    "Ir para definição")
                map("gD",  vim.lsp.buf.declaration,   "Ir para declaração")
                map("gr",  vim.lsp.buf.references,    "Referências")
                map("gI",  vim.lsp.buf.implementation,"Implementação")

                -- Informação
                map("K",          vim.lsp.buf.hover,        "Hover docs")
                map("<leader>rn", vim.lsp.buf.rename,        "Renomear símbolo")
                map("<leader>ca", vim.lsp.buf.code_action,   "Code action")

                -- Diagnósticos
                map("<leader>e",  vim.diagnostic.open_float, "Ver erro")
                map("[d",         vim.diagnostic.goto_prev,  "Erro anterior")
                map("]d",         vim.diagnostic.goto_next,  "Próximo erro")
            end,
        })

        vim.diagnostic.config({
            virtual_text = true,
            signs = true,
            inderline = true,
            update_in_insert = false,
        })
    end 
}
