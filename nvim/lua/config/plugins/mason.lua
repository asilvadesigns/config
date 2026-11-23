local M = {}

-- To update OLS to the latest nightly, run :MasonUpdate, then
-- :MasonInstall --force ols@nightly and restart Neovim.
-- The nightly tag stays the same between builds, so force a reinstall.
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
      "tsc",
      "yamlls",
      "zls",
    },
  })
end

return M
