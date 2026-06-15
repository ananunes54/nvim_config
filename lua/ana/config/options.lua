vim.opt.clipboard:append("unnamedplus")
vim.opt.isfname:append("@-@")

-- retira o "banner" do explorador de arquivos
vim.g.netrw_banner = 0

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- tem a ver com quebra de linha do codigo
vim.opt.wrap = true 
vim.opt.linebreak = true
-- para ir de linha em linha (quando quebrada) usar gj/gk, g0/g$
--
vim.opt.smartindent = true

vim.opt.inccommand = "split"

-- divide a tela para coisas como :help
vim.opt.splitbelow = true
vim.opt.splitright = true

-- se nao tiver nenhuma letra maiuscula, nao sera case sensitive, mas se torna case sensite se tiver pelo menos uma letra maiuscula
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- deixa apenas uma barra de status mesmo se as telas forem divididas
vim.opt.laststatus = 3

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.opt.undofile = true

--mantem 10 linhas acima e abaixo quando scrolla
vim.opt.scrolloff = 10

-- adiciona coluna para sinais
vim.opt.signcolumn = "auto"
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })

--desativa a barra de comandos visivel
vim.opt.cmdheight = 0

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.opt.termguicolors = true
