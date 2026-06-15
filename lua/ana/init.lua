require("ana.remap")
require("ana.config.lazy")
require("ana.config.options")
require("ana.plugins.lsp")
require("ana.lsp")
require("ana.plugins.treesitter")

-- Garante que a coluna de sinais mantenha a cor desejada mesmo após o tema carregar
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- Para outras cores, substitua "none" pelo código hexadecimal (ex: "#FF0000")
    vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
  end,
})
