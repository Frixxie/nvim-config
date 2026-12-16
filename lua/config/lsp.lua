require("mason").setup()

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then
            return
        end

        local bufnr = ev.buf
        local opts = { buffer = bufnr }

        if client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
        end

        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "<leader>d", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "<leader>i", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "<leader>k", vim.lsp.buf.signature_help, opts)
        vim.keymap.set("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, opts)
        vim.keymap.set("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, opts)
        vim.keymap.set("n", "<leader>wl", function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        end, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>r", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, opts)
        vim.keymap.set("n", "<leader>th", function()
            vim.lsp.inlay_hint.enable(
                not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }),
                { bufnr = bufnr }
            )
        end, { buffer = bufnr, desc = "Toggle inlay hints" })
    end,
})

local servers = {
    "ts_ls",
    "clangd",
    "ruff",
    "pyright",
    "omnisharp",
    "hls",
    "rust_analyzer",
    "tinymist",
    "harper_ls",
    "biome",
    "cssls",
}

-- No maintained PostCSS server exists, so cssls handles PostCSS files too
vim.lsp.config("cssls", {
    filetypes = { "css", "scss", "less", "postcss" },
    settings = {
        css = { validate = true, lint = { unknownAtRules = "ignore" } },
    },
})

vim.lsp.enable(servers)


function ToggleCopilot()
    local enable = not vim.lsp.is_enabled("copilot")
    vim.lsp.enable("copilot", enable)
    vim.lsp.inline_completion.enable(enable)
    vim.notify(enable and "Copilot enabled" or "Copilot disabled")
end

vim.keymap.set("i", "<C-l>", function()
    if not vim.lsp.inline_completion.get() then
        return "<C-l>"
    end
end, { expr = true, desc = "Accept the current inline completion" })
