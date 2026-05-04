require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls" }
vim.lsp.enable(servers) 

vim.lsp.config("zls", {
  capabilities = vim.lsp.protocol.make_client_capabilities(),
})

vim.lsp.enable("zls")


