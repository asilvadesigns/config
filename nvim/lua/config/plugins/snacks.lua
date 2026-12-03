---@diagnostic disable: missing-fields
local M = {}

---@param message string
---@param enabled boolean
local Toggle = function(message, enabled)
  local status = ""

  if enabled then
    status = ""
  end

  return status .. " Toggle " .. message
end

local color_picker_enabled = function()
  if package.loaded["oklch-color-picker"] then
    local ok, enabled = pcall(function()
      return require("oklch-color-picker").highlight.is_enabled()
    end)
    if ok then
      return enabled
    end
  end

  return _G.enable_color_picker
end

---@class PaletteEntry
---@field text string
---@field cmd string | fun(): nil
---@return table<string, PaletteEntry>
local command_palette_items = function()
  local items = {
    { text = "Commands",                                                    cmd = "silent lua Snacks.picker.commands()" },
    { text = "Colorschemes",                                                cmd = 'silent lua Snacks.picker.colorschemes({ layout = { preview = "colorscheme" } })' },
    { text = "Copy file path (Absolute)",                                   cmd = "CopyAbsolutePath" },
    { text = "Copy file path (Relative)",                                   cmd = "CopyRelativePath" },
    { text = "Copy filetype",                                               cmd = "CopyFiletype" },
    { text = "Datetime",                                                    cmd = "Datetime" },
    { text = "Datetime MM-DD-YYYY",                                         cmd = "DatetimeMMDDYYYY" },
    { text = "Diagnostics",                                                 cmd = "Trouble diagnostics" },
    { text = "Fold (level 0 or reset)",                                     cmd = "setlocal foldlevel=99" },
    { text = "Fold (level 1)",                                              cmd = "setlocal foldlevel=0" },
    { text = "Fold (level 2)",                                              cmd = "setlocal foldlevel=1" },
    { text = "Fold (level 3)",                                              cmd = "setlocal foldlevel=2" },
    { text = "Fold (level 4)",                                              cmd = "setlocal foldlevel=3" },
    -- { text = "Format (Biome)",                                              cmd = "FormatWithBiome" },
    -- { text = "Format (Lsp)",                                                cmd = "FormatWithLsp" },
    -- { text = "Format (Prettier)",                                           cmd = "FormatWithPrettier" },
    -- { text = "Format (default)",                                            cmd = "Format" },
    { text = "View Git Diff",                                               cmd = "DiffviewOpen" },
    { text = "View Git Staged",                                             cmd = "DiffviewOpen --cached" },
    { text = "Close Git Diff",                                              cmd = "DiffviewClose" },
    { text = "View Git History",                                            cmd = "DiffviewFileHistory" },
    { text = "View Git Hunk",                                               cmd = "Gitsigns preview_hunk" },
    { text = "View Git Status (Neogit)",                                    cmd = "Neogit" },
    { text = "Help",                                                        cmd = "silent lua Snacks.picker.help()" },
    { text = "Highlights",                                                  cmd = "silent lua Snacks.picker.highlights()" },
    { text = "Keymaps",                                                     cmd = "silent lua Snacks.picker.keymaps()" },
    { text = "Deps Update",                                                 cmd = "DepsUpdate" },
    { text = "Lazy",                                                        cmd = "Lazy" },
    { text = "Deps Update",                                                 cmd = "DepsUpdate" },
    { text = "Mason",                                                       cmd = "Mason" },
    { text = "Notifications",                                               cmd = "silent lua Snacks.notifier.show_history()" },
    { text = "Remove All Marks",                                            cmd = "delm! | delm A-Z0-9" },
    { text = "Remove Other Buffers",                                        cmd = "only|bd|e#" },
    { text = "Rename File",                                                 cmd = "RenameFile" },
    { text = "Find/Search (file)",                                          cmd = "SearchFile" },
    { text = "Find/Search (project)",                                       cmd = "SearchProject" },
    { text = "Show Line Numbers",                                           cmd = "ShowLineNumbers" },
    { text = "Show Relative Numbers",                                       cmd = "ShowRelativeLineNumbers" },
    { text = "Hide Line Numbers",                                           cmd = "HideLineNumbers" },
    { text = "Symbols",                                                     cmd = "silent lua Snacks.picker.lsp_symbols()" },
    { text = Toggle("Auto Pairs", _G.enable_auto_pair),                     cmd = "ToggleAutoPairs" },
    { text = Toggle("Color Picker", color_picker_enabled()),                cmd = "ColorPickerToggle" },
    { text = Toggle("Completion", _G.enable_autocompletion),                cmd = "ToggleCompletion" },
    { text = Toggle("Context", _G.show_treesitter_context),                 cmd = "ToggleTreesitterContext" },
    { text = Toggle("Cursor Line", _G.show_cursorline),                     cmd = "ToggleCursorLine" },
    { text = Toggle("Diagnostics", _G.show_diagnostics),                    cmd = "ToggleDiagnostics" },
    { text = Toggle("Diagnostic Text", _G.show_diagnostics_text),           cmd = "ToggleDiagnosticText" },
    { text = Toggle("Diagnostic Underline", _G.show_diagnostics_underline), cmd = "ToggleDiagnosticUnderline", },
    { text = Toggle("Git Blame", _G.show_gitblame),                         cmd = "ToggleGitBlame" },
    { text = Toggle("Git Signs", _G.show_gitsigns),                         cmd = "ToggleGitSigns" },
    { text = Toggle("Hide All", _G.hide_all),                               cmd = "ToggleHideAll" },
    { text = Toggle("Illuminate", _G.show_illuminate),                      cmd = "ToggleIlluminate" },
    { text = Toggle("Indent Lines", _G.show_indent_lines),                  cmd = "ToggleIndentLines" },
    { text = Toggle("Inlay Hints", _G.show_inlay_hints),                    cmd = "ToggleInlayHints" },
    { text = Toggle("Invisible Chars", _G.show_invisible_chars),            cmd = "ToggleInvisibleChars" },
    { text = Toggle("Line Wrap", _G.enable_line_wrap),                      cmd = "ToggleLineWrap" },
    { text = Toggle("Scrollbar", _G.show_scrollbar),                        cmd = "ToggleScrollbar" },
    { text = Toggle("Smooth Scroll", _G.enable_smooth_scroll),              cmd = "ToggleSmoothScroll" },
    { text = Toggle("Statusline", _G.show_statusline),                      cmd = "ToggleStatusline" },
    { text = Toggle("Syntax Highlight", _G.enable_syntax_highlight),        cmd = "ToggleSyntaxHighlight" },
    { text = Toggle("Vimade", _G.show_vimade),                              cmd = "ToggleVimade" },
    { text = Toggle("Winbar", _G.show_winbar),                              cmd = "ToggleWinbar" },
    { text = Toggle("Zen Mode", _G.enable_zen_mode),                        cmd = "ToggleZenMode" },
    { text = Toggle("Trouble", _G.trouble_visible),                         cmd = "Trouble" },
  }

  local seen = {}
  for _, client in ipairs(vim.lsp.get_clients()) do
    if not seen[client.name] then
      seen[client.name] = true
      table.insert(items, {
        text = "Restart " .. client.name,
        cmd = "lsp restart " .. client.name,
      })
    end
  end

  return items
end

local MAX_WIDTH = 140
local PRESET = "dropdown" -- dropdown | vscode | ivy | select

M.setup = function()
  vim.api.nvim_create_user_command("ToggleIlluminate", function()
    _G.show_illuminate = not _G.show_illuminate
    if _G.show_illuminate then
      Snacks.words.enable()
    else
      Snacks.words.disable()
    end
  end, {})

  require("snacks").setup({
    ---@class snacks.picker.Config
    picker = {
      enabled = true,
      layout = {
        preset = PRESET, -- dropdown | vscode | ivy | select
        preview = false,
        reverse = false,
      },
      layouts = {
        select = {
          layout = {
            max_height = 40,
            max_width = MAX_WIDTH,
            width = 0.8,
            height = 0.8,
          },
        },
        dropdown = {
          layout = {
            max_height = 40,
            max_width = MAX_WIDTH,
            width = 0.8,
            height = 0.6,
            row = 6,
          },
        },
        vscode = {
          layout = {
            border = "none",
            height = 0.6,
            row = 4,
          },
        },
      },
      matcher = {
        cwd_bonus = true,
        frecency = true,
      },
      formatters = {
        file = {
          filename_first = false,
          truncate = MAX_WIDTH,
        },
      },
      icons = {
        files = {
          enabled = false,
        },
      },
      sources = {
        ["command_palette"] = {
          format = "text",
          layout = {
            preview = false,
          },
          confirm = function(picker, item)
            --- TODO: could add logic such that if an item is a toggle to keep open for visualizing the toggle.
            picker:close()
            vim.schedule(function()
              local cmd = item.cmd
              if type(cmd) == "function" then
                cmd()
              elseif type(cmd) == "string" then
                vim.cmd(cmd)
              end
            end)
          end,
        },
      },
      ui_select = true,
      win = {
        input = {
          keys = {
            ["<C-c>"] = { "close" },
            ["<Esc>"] = { "close", mode = { "n", "i" } },
            ["<c-u>"] = { "list_scroll_up", mode = { "n" } },
          },
        },
      },
    },
    input = {
      enabled = false,
    },
    styles = {
      notification_history = {
        backdrop = false,
        position = "bottom",
      },
    },
    profiler = {
      enabled = false,
    },
    words = {
      enabled = _G.show_illuminate,
      debounce = 50,
      modes = { "n" },
      filter = function(buf)
        return vim.g.snacks_words ~= false
          and vim.b[buf].snacks_words ~= false
          and not vim.tbl_contains({ "NvimTree", "fugitiveblame", "fyler", "grug-far", "markdown", "oil" }, vim.bo[buf].filetype)
      end,
    },
    indent = {
      enabled = _G.show_indent_lines,
      only_current = true,
      animate = { enabled = false },
      chunk = { enabled = false },
      scope = { enabled = false }, --use this for current scope
    },
    bigfile = {
      enabled = true,
      notify = true,
      size = 1 * 1024 * 1000, -- 1MB
      ---@param ctx {buf: number, ft:string}
      setup = function(ctx)
        vim.notify("large file detected")
        Snacks.util.wo(0, { foldmethod = "manual", statuscolumn = "", conceallevel = 0 })

        if vim.fn.exists(":DisableLineWrap") > 0 then
          vim.cmd("DisableLineWrap")
        end

        if vim.fn.exists(":ScrollViewDisable") > 0 then
          vim.cmd("ScrollViewDisable")
        end

        if vim.fn.exists(":NoMatchParen") > 0 then
          vim.cmd("NoMatchParen")
        end

        if vim.fn.exists(":TSBufDisable") > 0 then
          vim.cmd("TSBufDisable highlight")
        end

        vim.schedule(function()
          vim.bo[ctx.buf].syntax = ctx.ft
        end)
      end,
    },
    dashboard = {
      enabled = true,
      preset = {
        keys = {
          { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = " ", key = "x", desc = "Oil", action = ":Oil" },
          { icon = " ", key = "s", desc = "Search", action = ":SearchProject" },
          { icon = " ", key = "e", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
          { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
          { icon = " ", key = "m", desc = "Mason", action = ":Mason" },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
      },
    },
    notifier = {
      enabled = true,
      style = "compact",
      timeout = 1000,
      width = {
        min = 40,
        max = 40,
      },
    },
    -- NOTE: obnoxious performance
    statuscolumn = {
      enabled = false,
      -- "sign"
      -- left = { "git", "sign", "mark" }, -- priority of signs on the left (high to low)
      left = { "git", "sign" }, -- priority of signs on the left (high to low)
      right = { "fold" },       -- priority of signs on the right (high to low)
      -- right = {}, -- priority of signs on the right (high to low)
      folds = {
        open = false, -- show open fold icons
      },
      git = {
        patterns = {
          "GitSign",
          "MiniDiffSign",
        },
      },
      refresh = 50,
    },
    scroll = {
      enabled = _G.enable_smooth_scroll,
      animate = {
        duration = { step = 25, total = 125 },
        easing = "outSine",
      },
      animate_repeat = {
        delay = 50,
        duration = { step = 5, total = 50 },
        easing = "linear",
      },
    },
  })

  --- https://www.reddit.com/r/neovim/comments/1n8phfh/snacks_picker_wont_open_a_file_in_an_oil_buffer/
  --- nasty little bug, I want to select the current buffer even in oil.
  local Core = require("snacks.picker.core.main")
  local orig_new = Core.new

  Core.new = function(opts)
    opts = vim.tbl_extend("force", {
      float = false,
      file = true,
      current = false, -- keep Snacks' semantics
    }, opts or {})

    -- Call original constructor
    local picker = orig_new(opts)
    picker.win = vim.api.nvim_get_current_win()
    return picker
  end

  --- actions
  vim.api.nvim_create_user_command("Actions", function()
    --- @diagnostic disable-next-line: undefined-field
    Snacks.picker.command_palette({ items = command_palette_items() })
  end, {})
  vim.keymap.set("n", "<leader>a", ":Actions<CR>", { desc = "Fuzzy actions", silent = true })

  --- buffers
  vim.keymap.set("n", "<leader>b", function()
    Snacks.picker.buffers({ filter = { cwd = true } })
  end, { desc = "Fuzzy buffers" })

  --- recent
  vim.keymap.set("n", "<leader>e", function()
    Snacks.picker.recent({ filter = { cwd = true }, sort_lastused = true })
  end, { desc = "Fuzzy oldfiles" })

  --- symbols
  vim.keymap.set("n", "<leader>o", function()
    Snacks.picker.lsp_symbols()
    -- Snacks.picker.lsp_symbols({
    --   filter = {
    --     default = {
    --       "Class",
    --       "Constructor",
    --       -- "Enum",
    --       -- "Field",
    --       "Function",
    --       "Interface",
    --       "Method",
    --       -- "Module",
    --       -- "Namespace",
    --       -- "Package",
    --       "Property",
    --       -- "Struct",
    --       -- "Trait",
    --     },
    --   },
    --   layout = {
    --     preset = PRESET,
    --     preview = false, -- meh...
    --   },
    -- })
  end, { desc = "Fuzzy symbols" })

  --- resume
  vim.keymap.set("n", "<leader><leader>", function()
    Snacks.picker.resume()
  end, { desc = "Fuzzy resume" })

  --- files
  vim.keymap.set("n", "<leader>f", function()
    Snacks.picker.files()
  end, { desc = "Fuzzy files" })

  --- grep
  vim.keymap.set("n", "<leader>g", function()
    Snacks.picker.grep()
  end, { desc = "Fuzzy grep" })

  --- projects
  vim.keymap.set("n", "<leader>p", function()
    Snacks.picker.projects()
  end, { desc = "Fuzzy projects" })

  --- lines
  vim.keymap.set("n", "<leader>l", function()
    ---@diagnostic disable-next-line: missing-fields
    Snacks.picker.lines({
      layout = {
        preset = PRESET,
        preview = "preview",
        reverse = false,
      },
      -- on_close = function(picker)
      --   if (picker.input) then
      --
      --   end
      -- end
      -- sort = {
      --   fields = { "idx" }, --- could add "score:desc", for fuzzy match score
      -- },
    })
  end, { desc = "Fuzzy buffer lines" })

  vim.api.nvim_create_autocmd("LspProgress", {
    ---@param ev {data: {client_id: integer, params: lsp.ProgressParams}}
    callback = function(ev)
      local spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
      vim.notify(vim.lsp.status(), "info", {
        id = "lsp_progress",
        title = "LSP Progress",
        opts = function(notif)
          notif.icon = ev.data.params.value.kind == "end" and " "
              or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
        end,
      })
    end,
  })

  ---
  --- Section: Toggle Indent Lines
  ---
  vim.api.nvim_create_user_command("ToggleIndentLines", function()
    if Snacks.indent.enabled then
      Snacks.indent.disable()
    else
      Snacks.indent.enable()
    end
    _G.show_indent_lines = not _G.show_indent_lines
  end, {})

  ---
  --- Section: Disable Snacks Animation During Blink CMP
  ---
  --- https://github.com/Saghen/blink.cmp/issues/1710#issuecomment-2868735177
  local group = vim.api.nvim_create_augroup("BlinkCmpSnacksToggle", { clear = true })
  vim.api.nvim_create_autocmd("User", {
    group = group,
    pattern = "BlinkCmpMenuOpen",
    callback = function()
      vim.g.snacks_animate = false
    end,
  })

  vim.api.nvim_create_autocmd("User", {
    group = group,
    pattern = "BlinkCmpMenuClose",
    callback = function()
      vim.g.snacks_animate = true
    end,
  })

  ---
  --- Section: Smooth Scroll
  ---
  vim.api.nvim_create_user_command("ToggleSmoothScroll", function()
    _G.enable_smooth_scroll = not _G.enable_smooth_scroll
    if _G.enable_smooth_scroll then
      Snacks.scroll.enable()
    else
      Snacks.scroll.disable()
    end
  end, {})
end

return M
