local gh = function(x) return "https://github.com/" .. x end


-- Parsers are installed by ts.install() at startup, so only updates need :TSUpdate
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({
    gh("echasnovski/mini.nvim"),
    gh("navarasu/onedark.nvim"),
    gh("stevearc/oil.nvim"),
    gh("ibhagwan/fzf-lua"),
    gh("rafamadriz/friendly-snippets"),
    gh("saghen/blink.lib"),
    { src = gh("saghen/blink.cmp"), version = "main" },
    gh("neovim/nvim-lspconfig"),
    gh("williamboman/mason.nvim"),
    gh("nvim-treesitter/nvim-treesitter")
})

vim.cmd.packadd("nvim.undotree")
vim.cmd.packadd("nvim.difftool")

require("options")
require("keybindings")

require("onedark").setup({ style = "dark" })
require("onedark").load()

require("config/mini")
require("config/oil")
require("config/fzf-lua")
require("config/blink")
require("config/lsp")
require("config/treesitter")

require("status")

require('vim._core.ui2').enable({})
