---@diagnostic disable: missing-fields
local M = {}

M.setup = function()
  --- TODO: will need to update to handle color changes...
  local colors = require("catppuccin.palettes").get_palette("frappe")
  local scrollbar = require("scrollbar")

  scrollbar.setup({
    set_highlights = true,
    marks = {
      Cursor = {
        text = "—",
        priority = 0,
        highlight = { fg = colors.sky },
      },
      Search = { highlight = { fg = colors.green } },
      Error = { highlight = { fg = colors.red } },
      Warn = { highlight = { fg = colors.yellow } },
      Info = { highlight = { fg = colors.blue } },
      Hint = { highlight = { fg = colors.teal } },
      Misc = { highlight = { fg = colors.mauve } },
    },
    exclude = {
      filetypes = {
        "DressingInput",
        "NvimTree",
        "oil",
        "TelescopePrompt",
        "cmp_docs",
        "cmp_menu",
        "dropbar_menu",
        "dropbar_menu_fzf",
        "noice",
        "prompt",
      },
    },
    providers = {
      cursor = true,
      diagnostic = true,
      search = true,
      marks = false,
      gitsigns = false,
      ale = false,
    },
    scrollbar = {
      show = _G.show_scrollbar,
      visibility = "all",
      -- v1 drew the thumb and marks without a colored track behind them.
      layout = { columns = { { "thumb", "marks" } } },
      thumb = {
        highlight = { bg = colors.surface1 },
        blend = 0,
      },
    },
  })

  vim.api.nvim_create_user_command("ToggleScrollbar", function()
    _G.show_scrollbar = not _G.show_scrollbar
    if _G.show_scrollbar then
      scrollbar.show()
    else
      scrollbar.hide()
    end
  end, {})


end

return M
