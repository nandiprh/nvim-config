require("mason").setup()

require("mason-lspconfig").setup({
  ensure_installed = {
    "clangd",
    "pyright",
    "hls",
    "rust_analyzer",
    "gopls",
  },
  automatic_installation = true,
})

vim.lsp.config("clangd", {})
vim.lsp.config("pyright", {})
vim.lsp.enable("clangd")
vim.lsp.enable("pyright")
vim.lsp.config("hls", {})
vim.lsp.config("rust_analyzer", {})
vim.lsp.config("gopls", {})
vim.lsp.enable("hls")
vim.lsp.enable("rust_analyzer")
vim.lsp.enable("gopls")

-- keymaps when lsp attaches to a buffer
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local map = vim.keymap.set
    local opts = { buffer = args.buf }
    map("n", "gd", vim.lsp.buf.definition, opts)
    map("n", "gr", vim.lsp.buf.references, opts)
    map("n", "K", vim.lsp.buf.hover, opts)
    map("n", "<leader>rn", vim.lsp.buf.rename, opts)
    map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    map("n", "[d", vim.diagnostic.goto_prev, opts)
    map("n", "]d", vim.diagnostic.goto_next, opts)
  end,
})
