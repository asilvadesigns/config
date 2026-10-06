local M = {}

M.setup = function()
  local highlight = require("oklch-color-picker").highlight

  ---@diagnostic disable-next-line: missing-fields
  require("oklch-color-picker").setup({
    highlight = {
      style = "virtual_left",
      enabled = _G.enable_color_picker,
    },
  })

  vim.api.nvim_create_user_command("ColorPickerToggle", function()
    if _G.enable_color_picker then
      highlight.disable()
    else
      highlight.enable()
    end

    local ok, enabled = pcall(highlight.is_enabled)
    _G.enable_color_picker = ok and enabled or not _G.enable_color_picker
  end, {})
end

return M
