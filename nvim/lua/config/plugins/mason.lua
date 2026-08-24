local M = {}

M.setup = function()
  require("mason").setup({
    ui = {
      border = "rounded",
      backdrop = 100,
    },
  })

  require("mason-lspconfig").setup({
    ensure_installed = {
      "basedpyright",
      "biome",
      "clangd",
      "cssls",
      "glsl_analyzer",
      "gopls",
      "jsonls",
      "lua_ls",
      "ols",
      "postgres_lsp",
      "rust_analyzer",
      "shfmt",
      "slangd",
      "sourcekit",
      "superhtml",
      "tailwindcss",
      "templ",
      "tsgo",
      "yamlls",
      "zls",
    },
  })
end

return M
