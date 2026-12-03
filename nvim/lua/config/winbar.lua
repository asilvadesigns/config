if _G.hide_all then
  _G.show_statusline = false
  _G.show_winbar = false
else
  if _G.show_statusline then
    vim.opt.statusline = ""
  else
    vim.opt.laststatus = 0
    vim.opt.statusline = "%{repeat('─', winwidth('.'))}"
  end

  if _G.show_winbar then
    vim.opt.winbar = ""
  else
    vim.opt.winbar = nil
  end
end

local should_winbar_icon_use_color = false

--- @type table<integer, string>
local statusline_cache = {}

--- @type table<integer, string>
local winbar_cache = {}

--- @type table<string, boolean>
local excluded_filetypes = {
  ["NeogitStatus"] = true,
  ["NvimTree"] = true,
  -- ["grug-far"] = true,
  ["help"] = true,
  ["neo-tree"] = true,
  ["no-neck-pain"] = true,
  -- ["oil"] = true,
  -- ["qf"] = true,
  ["toggleterm"] = true,
}

local severity = vim.diagnostic.severity
local severity_order = { severity.ERROR, severity.WARN, severity.INFO, severity.HINT }
local severity_hl = {
  [severity.ERROR] = "DiagnosticSignError",
  [severity.HINT] = "DiagnosticSignHint",
  [severity.INFO] = "DiagnosticSignInfo",
  [severity.WARN] = "DiagnosticSignWarn",
}
local severity_icon = {
  [severity.ERROR] = " ", --signs.icons.square,
  [severity.HINT] = " ", --signs.icons.square,
  [severity.INFO] = " ", --signs.icons.square,
  [severity.WARN] = " ", --signs.icons.square,
}

---@param buf_id integer | nil
---@return string
local function get_diagnostics(buf_id)
  if not _G.show_diagnostics then
    return ""
  end

  local d_count = vim.diagnostic.count(buf_id)
  local d_parts = {}

  for _, sev in ipairs(severity_order) do
    local count = d_count[sev]
    if count and count > 0 then
      -- table.insert(d_parts, string.format(" %%#%s#%s %d%%*", severity_hl[sev], severity_icon[sev], count))
      table.insert(d_parts, string.format("%%#%s#%s %d%%*", severity_hl[sev], severity_icon[sev], count))
    end
  end

  return table.concat(d_parts)
end

---@param buf_id integer
---@param is_winbar boolean
---@return string
local function get_modified(buf_id, is_winbar)
  if vim.api.nvim_get_option_value("modified", { buf = buf_id }) then
    if is_winbar then
      return "%#Normal#󰰑%*"
    end
    return "󰰑" ---󰈸 
  else
    return "" ---""
  end
end

---@param buf_id integer
---@param is_winbar boolean
---@param cwd string
---@return string
local function get_filename(buf_id, is_winbar, cwd)
  if cwd:sub(-1) ~= "/" then
    cwd = cwd .. "/"
  end

  local filepath = vim.api.nvim_buf_get_name(buf_id)
  local filetype = vim.bo[buf_id].filetype

  if filetype == "noice" then
    return "Noice"
  end

  if filetype == "oil" then
    local p = vim.fn.fnamemodify(filepath:gsub("^oil://", ""), ":p")
    return p:sub(1, #cwd) == cwd and p:sub(#cwd + 1) or p
  end

  if filetype == "trouble" then
    return "Diagnostics"
  end

  if filetype == "qf" then
    return "Quickfix List"
  end

  local filename = vim.fn.fnamemodify(filepath, ":t")
  if filename == "" then
    return ""
  end

  --- removes cwd from filepath unless filepath is cwd
  if filepath:sub(1, #cwd) == cwd then
    filepath = filepath:sub(#cwd + 1)
  end

  --- removes filename from filepath unless filepath is filename
  if filepath:sub(- #filename) == filename then
    filepath = filepath:sub(1, - #filename - 1)
  end

  local icon, color
  local devicons = package.loaded["nvim-web-devicons"]
  if devicons then
    icon, color = devicons.get_icon_by_filetype(filetype, { color_icons = false })
  end
  if icon == nil then
    color = ""
    icon = ""
  end
  if not should_winbar_icon_use_color then
    color = ""
  end

  if is_winbar then
    return filepath .. filename .. " " .. "%#" .. color .. "#" .. icon .. "%*"
  end

  return "%*" .. filepath .. filename .. "%*"
end

local function enable_winbar(win_id, cwd)
  local buf_id = vim.api.nvim_win_get_buf(win_id)
  local win_config = vim.api.nvim_win_get_config(win_id)

  local filetype = vim.bo[buf_id].filetype
  local is_floating = win_config.relative ~= ""

  -- local is_active = vim.api.nvim_get_current_win() == win_id
  -- local is_active_icon = ""
  -- if is_active then
  --   is_active_icon = ""
  -- end
  local is_active_icon = ""
  -- local is_zen_icon = _G.enable_zen_mode and "󰰸" or "" ---

  if is_floating or excluded_filetypes[filetype] ~= nil then
    vim.api.nvim_set_option_value("winbar", nil, { win = win_id })
    winbar_cache[win_id] = nil
  else
    local winbar = ""
        .. is_active_icon
        .. " "
        .. get_filename(buf_id, true, cwd)
        .. " "
        .. get_modified(buf_id, true)
        .. " "
        -- .. is_zen_icon
        -- .. "%= %l/%L:%-3c" --- padding for column count
        .. "%="
        .. get_diagnostics(buf_id)
        .. "%#DevIconConfig# %l/%L:%-3c %*" --- or Normal, highlight group here is w/e, just something light

    -- Only update if changed
    if winbar_cache[win_id] ~= winbar then
      winbar_cache[win_id] = winbar
      vim.api.nvim_set_option_value("winbar", winbar, { win = win_id })
    end
  end
end

--- @param win_id integer
--- @return nil
local function disable_winbar(win_id)
  vim.api.nvim_set_option_value("winbar", nil, { win = win_id })
  winbar_cache[win_id] = nil
end

--- @param win_id integer
--- @param cwd string
--- @return nil
local function enable_statusline(win_id, cwd)
  vim.opt.laststatus = 3

  local buf_id = vim.api.nvim_win_get_buf(win_id)
  local win_config = vim.api.nvim_win_get_config(win_id)

  local filetype = vim.bo[buf_id].filetype
  local is_floating = win_config.relative ~= ""

  if is_floating or excluded_filetypes[filetype] ~= nil then
    vim.api.nvim_set_option_value("statusline", statusline_cache[win_id], { win = win_id })
  else
    local statusline = " "
        .. get_filename(buf_id, false, cwd)
        .. " "
        .. get_modified(buf_id, false)
        .. " "
        .. "%= %l/%L:%-3c %y"
        .. " "
    statusline_cache[win_id] = statusline
    vim.api.nvim_set_option_value("statusline", statusline_cache[win_id], { win = win_id })
  end
end

local function disable_statusline()
  vim.opt.laststatus = 0
  vim.opt.statusline = "%{repeat('─', winwidth('.'))}"
end

--- Renderers
local function render_statusline()
  local cwd = vim.fn.getcwd()

  local group = _G.show_statusline and "StatusLineGlobal" or "StatusLineLocal"
  local group_nc = group .. "NC"
  local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
  local hl_nc = vim.api.nvim_get_hl(0, { name = group_nc, link = false })
  vim.api.nvim_set_hl(0, "StatusLine", { fg = hl.fg, bg = hl.bg })
  vim.api.nvim_set_hl(0, "StatusLineNC", { fg = hl_nc.fg, bg = hl_nc.bg })

  if _G.show_statusline then
    enable_statusline(0, cwd)
  else
    disable_statusline()
  end
end

local function render_winbar()
  local cwd = vim.fn.getcwd()

  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if _G.show_winbar then
      enable_winbar(win, cwd)
    else
      disable_winbar(win)
    end
  end
end

local function render_popup()
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, {
    "-- hi! -- ",
  })

  local width, height = 10, 1
  local win_width = vim.api.nvim_win_get_width(0)
  local col = win_width
  local row = 0

  vim.api.nvim_open_win(buf, false, {
    relative = "win",
    width = width,
    focusable = false,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    anchor = "NE",
    border = "none",
    noautocmd = true,
  })
end
vim.api.nvim_create_user_command("OpenPopup", function()
  render_popup()
end, {})

local RenderGroup = vim.api.nvim_create_augroup("update_group", { clear = true })

--- Debounced render for frequent events like DiagnosticChanged
local diagnostic_timer = nil
local function render_debounced()
  if diagnostic_timer then
    diagnostic_timer:stop()
  end
  diagnostic_timer = vim.defer_fn(function()
    render_statusline()
    render_winbar()
  end, 50) -- 50ms debounce
end

--- Create Statusline autocmd and command
vim.api.nvim_create_autocmd("User", {
  pattern = "RefreshStatusline",
  group = RenderGroup,
  callback = function() end,
})

vim.api.nvim_create_user_command("ToggleStatusline", function()
  _G.show_statusline = not _G.show_statusline
  vim.api.nvim_exec_autocmds("User", { pattern = "RefreshStatusline" })
end, {})

--- Create Winbar autocmd and command
vim.api.nvim_create_autocmd("User", {
  pattern = "RefreshWinbar",
  group = RenderGroup,
  callback = function() end,
})

vim.api.nvim_create_user_command("ToggleWinbar", function()
  _G.show_winbar = not _G.show_winbar
  vim.api.nvim_exec_autocmds("User", { pattern = "RefreshWinbar" })
end, {})

--- Hide both
vim.api.nvim_create_user_command("ZenEnable", function()
  _G.show_statusline = false
  _G.show_winbar = false
  vim.api.nvim_exec_autocmds("User", { pattern = "RefreshStatusline" })
  vim.api.nvim_exec_autocmds("User", { pattern = "RefreshWinbar" })
end, {})

--- Show both
vim.api.nvim_create_user_command("ZenDisable", function()
  _G.show_statusline = true
  _G.show_winbar = true
  vim.api.nvim_exec_autocmds("User", { pattern = "RefreshStatusline" })
  vim.api.nvim_exec_autocmds("User", { pattern = "RefreshWinbar" })
end, {})

vim.api.nvim_create_user_command("ToggleHideAll", function()
  if _G.hide_all then
    vim.cmd("ZenDisable")
  else
    vim.cmd("ZenEnable")
  end
  _G.hide_all = not _G.hide_all
end, {})

--- Render Statusline and Winbar on autocmds (immediate)
vim.api.nvim_create_autocmd({
  "BufEnter", -- switching buffers in same window
  "BufModifiedSet",
  "BufNewFile",
  "BufReadPost",
  "BufWritePost",
  "DirChanged", -- cwd changed, paths need update
  "TabClosed",
  "WinEnter",
  "WinNew", -- new window created
}, {
  group = RenderGroup,
  callback = function()
    render_statusline()
    render_winbar()
  end,
})

--- Render Statusline and Winbar on autocmds (debounced for frequent events)
vim.api.nvim_create_autocmd({ "DiagnosticChanged" }, {
  group = RenderGroup,
  callback = render_debounced,
})

--- Render Statusline on vim.cmd("RefreshStatusline")
vim.api.nvim_create_autocmd({ "User" }, {
  group = RenderGroup,
  pattern = "RefreshStatusline",
  callback = render_statusline,
})

--- Render Winbar on vim.cmd("RefreshWinbar")
vim.api.nvim_create_autocmd({ "User" }, {
  group = RenderGroup,
  pattern = "RefreshWinbar",
  callback = render_winbar,
})
