return {
  "windwp/nvim-autopairs",
  event = "InsertEnter", -- Carrega o plugin apenas quando você entrar no modo de inserção
  dependencies = { "hrsh7th/nvim-cmp" }, -- Garante que o cmp esteja disponível para a integração
  config = function()
    local autopairs = require("nvim-autopairs")

    autopairs.setup({
      check_ts = true, -- Habilita o suporte ao Treesitter (ajuda a evitar fechar pares dentro de strings ou comentários)
      ts_config = {
        lua = { "string", "source" }, -- Não adiciona pares em nós de string do Treesitter em Lua
      },
    })

    -- Integração mágica com o nvim-cmp
    -- Isso faz com que, ao selecionar uma função no autocomplete, os parênteses () sejam adicionados sozinhos
    local cmp_autopairs = require("nvim-autopairs.completion.cmp")
    local cmp = require("cmp")

    cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
  end,
}
