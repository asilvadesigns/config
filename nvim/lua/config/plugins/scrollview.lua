---@diagnostic disable: missing-fields
local M = {}

local excluded_filetypes = {
  "DressingInput",
  "NvimTree",
  "TelescopePrompt",
  "cmp_docs",
  "cmp_menu",
  "dropbar_menu",
  "dropbar_menu_fzf",
  "noice",
  "prompt",
}

local function apply_highlights()
  local ok, palettes = pcall(require, "catppuccin.palettes")
  if not ok then
    return
  end

  local flavor = (vim.g.colors_name or ""):match("^catppuccin%-(.+)$") or "frappe"
  local colors = palettes.get_palette(flavor)

  vim.api.nvim_set_hl(0, "ScrollView", { bg = colors.surface1 })
  vim.api.nvim_set_hl(0, "ScrollViewCursor", { fg = colors.sky })
  vim.api.nvim_set_hl(0, "ScrollViewSearch", { fg = colors.green })
  vim.api.nvim_set_hl(0, "ScrollViewDiagnosticsError", { fg = colors.red })
  vim.api.nvim_set_hl(0, "ScrollViewDiagnosticsWarn", { fg = colors.yellow })
  vim.api.nvim_set_hl(0, "ScrollViewDiagnosticsInfo", { fg = colors.blue })
  vim.api.nvim_set_hl(0, "ScrollViewDiagnosticsHint", { fg = colors.teal })
end

---@param enabled boolean
local function set_enabled(enabled)
  _G.show_scrollbar = enabled

  if vim.fn.exists(":ScrollViewEnable") == 0 then
    local ok, lazy = pcall(require, "lazy")
    if ok then
      lazy.load({ plugins = { "nvim-scrollview" } })
    end
  end

  if vim.fn.exists(":ScrollViewEnable") == 0 then
    return
  end

  if enabled then
    vim.cmd("silent! ScrollViewEnable")
    vim.cmd("silent! ScrollViewRefresh")
  else
    vim.cmd("silent! ScrollViewDisable")
  end
end

function M.toggle()
  set_enabled(not _G.show_scrollbar)
end

function M.register_commands()
  vim.api.nvim_create_user_command("ToggleScrollbar", M.toggle, {})
end

function M.setup()
  apply_highlights()

  vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("scrollview-highlights", { clear = true }),
    desc = "Refresh ScrollView colors",
    callback = apply_highlights,
  })

  require("scrollview").setup({
    base = "right",
    column = 1,
    current_only = false,
    excluded_filetypes = excluded_filetypes,
    mode = "auto",
    on_startup = _G.show_scrollbar,
    signs_max_per_row = 1,
    signs_on_startup = { "cursor", "diagnostics", "search" },
    signs_scrollbar_overlap = "over",
    visibility = "overflow",
    winblend = 50,
    winblend_gui = 50,
    zindex = 40,

    cursor_priority = 100,
    cursor_symbol = "—",
    search_priority = 90,
    search_symbol = { "-", "=", "≡" },
    diagnostics_error_priority = 80,
    diagnostics_warn_priority = 80,
    diagnostics_info_priority = 80,
    diagnostics_hint_priority = 80,
    diagnostics_error_symbol = { "-", "=", "≡" },
    diagnostics_warn_symbol = { "-", "=", "≡" },
    diagnostics_info_symbol = { "-", "=", "≡" },
    diagnostics_hint_symbol = { "-", "=", "≡" },
    diagnostics_severities = {
      vim.diagnostic.severity.ERROR,
      vim.diagnostic.severity.WARN,
      vim.diagnostic.severity.INFO,
      vim.diagnostic.severity.HINT,
    },
  })

  set_enabled(_G.show_scrollbar)
end

return M
