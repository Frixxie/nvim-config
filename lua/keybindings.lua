vim.keymap.set("n", { "<CR>", "<leader>n" }, "<Cmd>nohlsearch<CR>")
vim.keymap.set("n", "<leader>r<space>", function()
    local view = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
end, { desc = "Trim trailing whitespace" })
vim.keymap.set("n", "<leader>w", ":w!<cr>", {})
vim.keymap.set("n", "<leader>o", ":Oil<cr>", {})
vim.keymap.set("n", "<leader>co", ":copen<cr>", {})
vim.keymap.set("n", "<leader>cn", ":cnext<cr>", {})
vim.keymap.set("n", "<leader>cp", ":cprev<cr>", {})

-- Keep the built-in <CR> where it opens a quickfix entry or runs a command-line window entry
local function keep_builtin_cr(args)
    vim.keymap.set("n", "<CR>", "<CR>", { buffer = args.buf })
end
vim.api.nvim_create_autocmd("FileType", { pattern = "qf", callback = keep_builtin_cr })
vim.api.nvim_create_autocmd("CmdwinEnter", { callback = keep_builtin_cr })

vim.keymap.set("n", "<leader>u", ":Undotree<cr>", { desc = "Toggle undotree" })

vim.keymap.set("n", "<leader>ce", function() ToggleCopilot() end, { desc = "Toggle Copilot LSP" })

vim.keymap.set("v", "<C-c>", '"+ygv', {})
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", {})

local opts = { noremap = true, silent = true }
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)
vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, opts)
vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, opts)
vim.keymap.set("n", "<leader>q", vim.diagnostic.setqflist, opts)
