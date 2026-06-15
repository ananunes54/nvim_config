return {
  "lewis6991/gitsigns.nvim",
  event = "BufReadPre", -- Carrega quando você abre um arquivo que já existe
  config = function()
    require("gitsigns").setup({
      signs = {
        add          = { text = '+' },
        change       = { text = '│' },
        delete       = { text = '_' },
        topdelete    = { text = '‾' },
        changedelete = { text = '~' },
        untracked    = { text = '┆' },
      },
      -- Habilita o "git blame" fantasma na linha atual (opcional, mude para false se não gostar)
      current_line_blame = true, 
    })
  end
}
