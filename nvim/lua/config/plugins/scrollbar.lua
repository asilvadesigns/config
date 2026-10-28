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

  local search_opts = {
    override_lens = function(render, posList, nearest, idx, relIdx)
      local sfw = vim.v.searchforward == 1
      local indicator, text, chunks
      local absRelIdx = math.abs(relIdx)
      if absRelIdx > 1 then
        indicator = ('%d%s'):format(absRelIdx, sfw ~= (relIdx > 1) and '' or '')
      elseif absRelIdx == 1 then
        indicator = sfw ~= (relIdx == 1) and '' or ''
      else
        indicator = ''
      end

      local lnum, col = unpack(posList[idx])
      if nearest then
        local cnt = #posList
        if indicator ~= '' then
          text = ('[%s %d/%d]'):format(indicator, idx, cnt)
        else
          text = ('[%d/%d]'):format(idx, cnt)
        end
        chunks = { { ' ' }, { text, 'HlSearchLensNear' } }
      else
        text = ('[%s %d]'):format(indicator, idx)
        chunks = { { ' ' }, { text, 'HlSearchLens' } }
      end

      render.setVirt(0, lnum - 1, col - 1, chunks, nearest)
    end
  }

  -- Scrollbar search marks are native; hlslens only renders the lenses.
  require("hlslens").setup(vim.tbl_extend("force", search_opts, { calm_down = false }))
end

return M
