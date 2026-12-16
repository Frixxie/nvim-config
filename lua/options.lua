local undodir = vim.fn.stdpath("state") .. "/undo"
vim.fs.mkdir(undodir, { parents = true })
vim.opt.undodir = undodir
vim.opt.undofile = true

vim.g.mapleader = " "

vim.opt.number = true
vim.opt.rnu = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.list = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.cursorline = true
vim.opt.inccommand = "split"
vim.opt.shortmess:append("u")

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.mouse = "a"
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true

vim.opt.completeopt = { "menu", "menuone", "noinsert", "fuzzy" }
vim.opt.pumborder = "rounded"

vim.opt.grepprg = "rg --vimgrep --no-heading --smart-case"

vim.filetype.add({ extension = { pcss = "postcss", postcss = "postcss" } })

vim.api.nvim_create_autocmd("FileType", {
    pattern = "cs",
    command = "compiler dotnet",
})

vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
    callback = function()
        vim.hl.hl_op({ on_visual = true })
    end,
})

vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0
