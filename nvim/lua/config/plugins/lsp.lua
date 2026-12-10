local M = {}

M.setup = function()
  -- Load lspconfig to register server configurations
  require("lspconfig")

  --- Biome
  vim.lsp.config("biome", {})
  vim.lsp.enable("biome")

  --- C/C++
  vim.lsp.config("clangd", {
    cmd = {
      "clangd",
      "--offset-encoding=utf-16",
    },
  })
  vim.lsp.enable("clangd")

  --- CSS
  vim.lsp.config("cssls", {
    settings = {
      css = {
        lint = {
          unknownAtRules = "ignore",
        },
      },
      scss = {
        lint = {
          unknownAtRules = "ignore",
        },
      },
    },
  })
  vim.lsp.enable("cssls")

  --- TAILWIND
  vim.lsp.config("tailwindcss", {
    filetypes = { "html", "css", "scss", "javascript", "javascriptreact", "typescript", "typescriptreact", "go", "templ" },
    settings = {
      tailwindCSS = {
        includeLanguages = {
          templ = "html",
          go = "html",
        },
        experimental = {
          classRegex = {
            'Class\\("([^"]*)"\\)',
            'activeClass\\("([^"]*)"\\)',
          },
        },
        validate = true,
      },
    },
  })
  vim.lsp.enable("tailwindcss")

  --- HTML
  -- vim.lsp.config('html', {
  --   filetypes = { "html", "templ" },
  -- })
  -- vim.lsp.enable("html")

  --- SUPER HTML
  vim.lsp.config("superhtml", {
    filetypes = { "html" },
  })
  vim.lsp.enable("superhtml")

  --- JSON
  vim.lsp.config("jsonls", {
    before_init = function(_, config)
      local ok, schemastore = pcall(require, "schemastore")
      if ok then
        config.settings.json.schemas = schemastore.json.schemas()
      end
    end,
    settings = {
      json = {
        validate = { enable = true },
      },
    },
  })
  vim.lsp.enable("jsonls")

  --- GLSL
  vim.lsp.config("glsl_analyzer", {})
  vim.lsp.enable("glsl_analyzer")

  --- GO
  vim.lsp.config("gopls", {
    settings = {
      gopls = {
        analyses = {
          unusedparams = true,
        },
        completeUnimported = true,
        usePlaceholders = true,
      },
    },
  })
  vim.lsp.enable("gopls")

  --- TEMPL
  vim.lsp.config("templ", {})
  vim.lsp.enable("templ")

  --- LUA
  vim.lsp.config('lua_ls', {
    settings = {
      Lua = {
        workspace = {
          checkThirdParty = false,
          library = {
            vim.fn.expand("/opt/homebrew/share/xmake/scripts/"),
          },
        },
        telemetry = { enable = false },
      },
    },
  })
  vim.lsp.enable("lua_ls")

  --- Odin
  vim.lsp.config("ols", {})
  vim.lsp.enable("ols")

  --- RUST
  vim.lsp.config("rust_analyzer", {
    settings = {
      ["rust-analyzer"] = {
        cargo = {
          allFeatures = true,
        },
        checkOnSave = true,
        check = {
          command = "clippy",
        },
      },
    },
  })
  vim.lsp.enable("rust_analyzer")


  --- TYPESCRIPT
  vim.lsp.config("tsc", {
    cmd = {
      vim.fn.stdpath("data") .. "/mason/bin/tsc",
      "--lsp",
      "--stdio",
    },
    settings = {
      typescript = {
        suggest = {
          autoImports = true,
        },
      },
    },
  })
  vim.lsp.enable("tsc")

  --- POSTGRESQL
  vim.lsp.config("postgres_lsp", {
    filetypes = { "sql" },
  })
  vim.lsp.enable("postgres_lsp")

  --- PYTHON
  vim.lsp.config("basedpyright", {})
  vim.lsp.enable("basedpyright")

  --- YAML
  vim.lsp.config("yamlls", {})
  vim.lsp.enable("yamlls")

  --- SWIFT
  vim.lsp.config("sourcekit", {
    filetypes = { "swift" },
  })
  vim.lsp.enable("sourcekit")

  --- ZIG
  vim.lsp.config("zls", {})
  vim.lsp.enable("zls")

  --- LSP Attach keymaps
  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
    callback = function(args)
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if client then
        client.server_capabilities.semanticTokensProvider = nil
      end

      local opts = { silent = true, buffer = args.buf }

      vim.keymap.set("n", "g.", vim.lsp.buf.code_action, opts)
      vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, opts)
      vim.keymap.set("n", "K", function()
        vim.lsp.buf.hover({ border = "rounded" })
      end, opts)

      vim.keymap.set("n", "gd", function()
        Snacks.picker.lsp_definitions({
          include_current = false,
          jump = { reuse_win = false },
        })
      end, opts)

      vim.keymap.set("n", "gi", function()
        Snacks.picker.lsp_implementations({ auto_confirm = true, layout = { preview = true } })
      end, opts)

      vim.keymap.set("n", "gr", function()
        Snacks.picker.lsp_references({ include_current = false, layout = { preview = true } })
      end, opts)
    end,
  })
end

return M
