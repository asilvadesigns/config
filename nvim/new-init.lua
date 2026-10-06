---@diagnostic disable: missing-fields
---

_G.enable_auto_pair = false
_G.enable_autocompletion = false
_G.enable_color_picker = true
_G.enable_dark_mode = true
_G.enable_syntax_highlight = true
_G.enable_line_wrap = false
_G.enable_smooth_scroll = false
_G.enable_zen_mode = false
_G.grug_instance_global = "grug-instance-global"
_G.grug_instance_local = "grug-instance-local"
_G.hide_all = false
_G.show_cursorline = true
_G.show_diagnostics = false
_G.show_diagnostics_text = false
_G.show_diagnostics_underline = true
_G.show_gitblame = false
_G.show_gitsigns = true
_G.show_illuminate = false
_G.show_indent_lines = false
_G.show_inlay_hints = false
_G.show_invisible_chars = false
_G.show_line_numbers = true
_G.show_relative_line_numbers = true
_G.show_scrollbar = true
_G.show_statusline = false
_G.show_treesitter_context = false
_G.show_winbar = true

if vim.loader then
  vim.loader.enable()
end

vim.g.mapleader = ","
vim.g.maplocalleader = " "

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python_provider = 0
vim.g.loaded_ruby_provider = 0

vim.opt.breakindent = true
vim.opt.cmdheight = 0
vim.opt.cursorline = _G.show_cursorline
vim.opt.diffopt = "internal,filler,closeoff,linematch:60"
vim.opt.expandtab = true
vim.opt.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]] --   ||   ||  

vim.opt.foldcolumn = "0" -- "0" to hide folds. "1" to show.
vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

vim.opt.modeline = false --- may want these some day but having issues with markdown files
vim.opt.guicursor =
"n-v-c:blocki,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait500-blinkoff250-blinkon250,sm:block-blinkwait500-blinkoff250-blinkon250"
vim.opt.ignorecase = true
vim.opt.list = show_invisible_chars
vim.opt.listchars = "nbsp:+,trail:·,extends:,precedes:,space:·,tab:»»" -- NOTE: tab must have 2 characters
vim.opt.redrawtime = 1500
vim.opt.scrolloff = 0
vim.opt.sessionoptions = "buffers,curdir,winsize,winpos" -- could include localoptions
vim.opt.shiftwidth = 2
vim.opt.showbreak = "↳  " -- slow on huge linebreaks for some reason
vim.opt.signcolumn = "yes"
vim.opt.showtabline = 1
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.swapfile = false
vim.opt.synmaxcol = 256
vim.opt.tabstop = 2
vim.opt.updatetime = 100

if not _G.enable_line_wrap then
  vim.cmd("set nowrap nolinebreak")
else
  vim.cmd("set wrap linebreak")
end

if _G.show_line_numbers then
  vim.cmd("set nu")
end

if _G.show_relative_line_numbers then
  vim.cmd("set rnu")
end

vim.schedule(function()
  vim.opt.clipboard = "unnamedplus"
end)

if vim.g.neovide then
  vim.o.guifont = "JetBrainsMono Nerd Font Mono"
  vim.g.neovide_floating_shadow = false
  vim.g.neovide_floating_z_height = 10
  vim.g.neovide_light_angle_degrees = 45
  vim.g.neovide_light_radius = 5
  vim.g.neovide_position_animation_length = 0
  vim.g.neovide_cursor_animation_length = 0.00
  vim.g.neovide_cursor_trail_size = 0
  vim.g.neovide_cursor_animate_in_insert_mode = false
  vim.g.neovide_cursor_animate_command_line = false
  vim.g.neovide_scroll_animation_far_lines = 0
  vim.g.neovide_scroll_animation_length = 0.00
end

---
--- Keymaps
---
vim.keymap.set("n", "<esc>", ":nohl<CR>", { desc = "Clear highlight" })

vim.keymap.set("i", "<c-l>", "<ESC>A", { desc = "Go to end of line" })
vim.keymap.set("i", "<c-h>", "<ESC>I", { desc = "Go to start of line" })

vim.keymap.set("n", "z1", "<CMD>setlocal foldlevel=0<CR>", { desc = "Fold level 1" })
vim.keymap.set("n", "z2", "<CMD>setlocal foldlevel=1<CR>", { desc = "Fold level 2" })
vim.keymap.set("n", "z3", "<CMD>setlocal foldlevel=2<CR>", { desc = "Fold level 3" })
vim.keymap.set("n", "z4", "<CMD>setlocal foldlevel=3<CR>", { desc = "Fold level 4" })
vim.keymap.set("n", "z0", "<CMD>setlocal foldlevel=99<CR>", { desc = "Reset fold level" })

vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true })
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true })

vim.keymap.set("n", "<ScrollWheelUp>", "<C-y>")
vim.keymap.set("n", "<ScrollWheelDown>", "<C-e>")
vim.keymap.set("i", "<ScrollWheelUp>", "<C-y>")
vim.keymap.set("i", "<ScrollWheelDown>", "<C-e>")
vim.keymap.set("v", "<ScrollWheelUp>", "<C-y>")
vim.keymap.set("v", "<ScrollWheelDown>", "<C-e>")

vim.keymap.set("n", "<leader>wh", "<C-w>h", { desc = "Focus left window" })
vim.keymap.set("n", "<leader>wj", "<C-w>j", { desc = "Focus bottom window" })
vim.keymap.set("n", "<leader>wk", "<C-w>k", { desc = "Focus top window" })
vim.keymap.set("n", "<leader>wl", "<C-w>l", { desc = "Focus right window" })

vim.keymap.set("n", "<leader>wo", "<C-w>o", { desc = "Close other windows" })
vim.keymap.set("n", "<leader>wq", "<C-w>q", { desc = "Close this window" })

vim.keymap.set("n", "<leader>w=", "<C-w>=", { desc = "Equalize windows" })
vim.keymap.set("n", "<leader>ws", "<C-w>s", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>wv", "<C-w>v", { desc = "Split window vertically" })

vim.keymap.set("n", "<leader>wH", "<C-w>H", { desc = "Go to the left window" })
vim.keymap.set("n", "<leader>wJ", "<C-w>J", { desc = "Go to the down window" })
vim.keymap.set("n", "<leader>wK", "<C-w>K", { desc = "Go to the up window" })
vim.keymap.set("n", "<leader>wL", "<C-w>L", { desc = "Go to the right window" })

vim.keymap.set("n", "<leader>d", "<C-d>", { desc = "Scroll down" })
vim.keymap.set("n", "<leader>u", "<C-u>", { desc = "Scroll up" })

vim.keymap.set("n", "<leader>s", ":silent! w<CR>", { desc = "Save", silent = true })

vim.keymap.set("n", "<leader>qf", ":qa!<CR>.", { desc = "Save and Quit", silent = true })

vim.keymap.set("n", "<", ":tabprevious<CR>", { desc = "Go to the previous tab" })
vim.keymap.set("n", ">", ":tabnext<CR>", { desc = "Go to the next tab" })
vim.keymap.set("n", "tl", ":tablast<CR>", { desc = "Go to the last tab" })
vim.keymap.set("n", "tn", ":tabnew<CR>", { desc = "Create new tab" })
vim.keymap.set("n", "to", ":tabonly<CR>", { desc = "Close other tabs" })
vim.keymap.set("n", "tq", ":tabclose<CR>", { desc = "Close this tab" })

vim.keymap.set("n", "<leader>1", ":tabn 1<CR>", { desc = "Go to tab 1" })
vim.keymap.set("n", "<leader>2", ":tabn 2<CR>", { desc = "Go to tab 2" })
vim.keymap.set("n", "<leader>3", ":tabn 3<CR>", { desc = "Go to tab 3" })
vim.keymap.set("n", "<leader>4", ":tabn 4<CR>", { desc = "Go to tab 4" })
vim.keymap.set("n", "<leader>5", ":tabn 5<CR>", { desc = "Go to tab 5" })
vim.keymap.set("n", "<leader>6", ":tabn 6<CR>", { desc = "Go to tab 6" })
vim.keymap.set("n", "<leader>7", ":tabn 7<CR>", { desc = "Go to tab 7" })
vim.keymap.set("n", "<leader>8", ":tabn 8<CR>", { desc = "Go to tab 8" })
vim.keymap.set("n", "<leader>9", ":tabn 9<CR>", { desc = "Go to tab 9" })

vim.keymap.set("v", "<Tab>", ">gv", { desc = "Add indent" })
vim.keymap.set("v", "<S-Tab>", "<gv", { desc = "Remove indent " })
vim.keymap.set("v", "p", '"_dP', { desc = "Paste" })

vim.keymap.set("t", "<esc>", [[<C-\><C-n>]])
vim.keymap.set("t", "<C-c>", [[<C-\><C-n>]])

-- @see: https://github.com/mhinz/vim-galore#saner-behavior-of-n-and-n
vim.keymap.set("n", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next search result" })
vim.keymap.set("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next search result" })
vim.keymap.set("o", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next search result" })
vim.keymap.set("n", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev search result" })
vim.keymap.set("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev search result" })
vim.keymap.set("o", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev search result" })

vim.keymap.set("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Go to prev diagnostic message" })

vim.keymap.set("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Go to next diagnostic message" })

vim.keymap.set("n", "[e", function()
  vim.diagnostic.jump({ count = -1, float = true, severity = "ERROR" })
end, { desc = "Go to prev error message" })

vim.keymap.set("n", "]e", function()
  vim.diagnostic.jump({ count = 1, float = true, severity = "ERROR" })
end, { desc = "Go to next error message" })

vim.keymap.set("n", "ge", vim.diagnostic.open_float, { desc = "Open diagnostic message" })

vim.keymap.set("n", "]c", ":cnext<CR>", { desc = "Go to next quickfix item" })

vim.keymap.set("n", "[c", ":cprev<CR>", { desc = "Go to prev quickfix item" })

---
--- Section: Plugins
---
local function github(repo)
  return "https://github.com/" .. repo
end

local function add_plugins(specs)
  vim.pack.add(specs, { load = true, confirm = false })
end

local function configure_plugin(name)
  require("config.plugins." .. name).setup()
end

vim.api.nvim_create_autocmd("PackChanged", {
  desc = "Update Treesitter parsers after plugin changes",
  callback = function(event)
    local name = event.data.spec.name
    local kind = event.data.kind

    if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
      if not event.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

-- Shared libraries
add_plugins({
  github("nvim-tree/nvim-web-devicons"),
  github("nvim-lua/plenary.nvim"),
})

-- Interface and sessions
add_plugins({
  { src = github("catppuccin/nvim"), name = "catppuccin" },
  github("folke/snacks.nvim"),
  github("folke/trouble.nvim"),
  github("rmagatti/auto-session"),
  github("stevearc/quicker.nvim"),
  { src = github("eero-lehtinen/oklch-color-picker.nvim"), version = vim.version.range("*") },
  github("kevinhwang91/nvim-hlslens"),
  github("petertriho/nvim-scrollbar"),
  { src = github("shortcuts/no-neck-pain.nvim"), version = vim.version.range("*") },
})

-- Editing
add_plugins({
  github("folke/ts-comments.nvim"),
  github("stevearc/conform.nvim"),
  github("axelvc/template-string.nvim"),
  github("gbprod/substitute.nvim"),
  github("kylechui/nvim-surround"),
  github("windwp/nvim-autopairs"),
  github("MagicDuck/grug-far.nvim"),
  github("Wansmer/treesj"),
  { src = github("jake-stewart/multicursor.nvim"), version = "1.0" },
  github("wurli/visimatch.nvim"),
  github("RRethy/vim-illuminate"),
  github("monaqa/dial.nvim"),
})

-- Files and navigation
add_plugins({
  github("nvim-tree/nvim-tree.lua"),
  github("stevearc/oil.nvim"),
  github("mrjones2014/smart-splits.nvim"),
})

-- Git
add_plugins({
  github("NeogitOrg/neogit"),
  github("sindrets/diffview.nvim"),
  github("lewis6991/gitsigns.nvim"),
})

-- Language tooling and completion
add_plugins({
  github("folke/lazydev.nvim"),
  github("mason-org/mason.nvim"),
  github("mason-org/mason-lspconfig.nvim"),
  github("neovim/nvim-lspconfig"),
  github("b0o/schemastore.nvim"),
  { src = github("saghen/blink.cmp"), version = vim.version.range("1.*") },
})

-- Treesitter and folding
add_plugins({
  github("nvim-treesitter/nvim-treesitter-context"),
  { src = github("nvim-treesitter/nvim-treesitter-textobjects"), version = "main" },
  { src = github("nvim-treesitter/nvim-treesitter"), version = "main" },
  github("kevinhwang91/promise-async"),
  github("kevinhwang91/nvim-ufo"),
})

-- Shared libraries
require("nvim-web-devicons").setup({ variant = "light" })

-- Interface and sessions
configure_plugin("snacks")
configure_plugin("trouble")
configure_plugin("auto-session")
configure_plugin("catppuccin")
configure_plugin("quicker")
configure_plugin("color-picker")
configure_plugin("hllens")
configure_plugin("scrollbar")
configure_plugin("no-neck-pain")

vim.keymap.set("n", "<leader>z", "<CMD>ToggleZenMode<CR>", { desc = "Toggle Zen Mode" })

-- Editing
require("ts-comments").setup({})
configure_plugin("conform")
require("template-string").setup({})
require("substitute").setup({})
require("nvim-surround").setup({})
configure_plugin("autopairs")
configure_plugin("grug-far")
require("treesj").setup({})
configure_plugin("multicursor")
require("visimatch").setup({ hl_group = "WVisiMatch", chars_lower_limit = 1 })
configure_plugin("illuminate")
configure_plugin("dial")

vim.keymap.set("n", "<leader>m", "<CMD>Format<CR>", { desc = "Format" })
vim.keymap.set("x", "X", function()
  require("substitute.exchange").visual()
end)
vim.keymap.set("x", "<leader>f", "<CMD>SearchFileVisual<CR>", { desc = "Find in file (visual)" })
vim.keymap.set("x", "<leader>s", "<CMD>SearchProjectVisual<CR>", { desc = "Find in project (visual)" })
vim.keymap.set("n", "<C-F>", "<CMD>SearchFile<CR>", { desc = "Find in file" })
vim.keymap.set("n", "<C-S>", "<CMD>SearchProject<CR>", { desc = "Find in project" })
vim.keymap.set("n", "<leader>tj", "<CMD>TSJJoin<CR>", { silent = true, desc = "Join TS nodes" })
vim.keymap.set("n", "<leader>tm", "<CMD>TSJToggle<CR>", { silent = true, desc = "Toggle TS nodes" })
vim.keymap.set("n", "<leader>ts", "<CMD>TSJSplit<CR>", { silent = true, desc = "Split TS nodes" })

-- Files and navigation
configure_plugin("nvim-tree")
configure_plugin("oil")
configure_plugin("smart-splits")

vim.keymap.set("n", "<leader>x", "<CMD>Oil<CR>", { desc = "Show Oil" })

-- Git
configure_plugin("neogit")
configure_plugin("gitsigns")

-- Language tooling and completion
require("lazydev").setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
    { path = "snacks.nvim", words = { "Snacks" } },
  },
})
configure_plugin("mason")
configure_plugin("lsp")
configure_plugin("blink")

-- Treesitter and folding
require("nvim-treesitter-textobjects").setup({})
configure_plugin("treesitter-context")
configure_plugin("treesitter")
configure_plugin("ufo")
vim.keymap.set({ "x", "o" }, "af", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
end, { desc = "Select around function" })
vim.keymap.set({ "x", "o" }, "if", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
end, { desc = "Select inside function" })

vim.api.nvim_create_user_command("DepsUpdate", function()
  vim.pack.update()
end, { desc = "Update plugins with vim.pack" })

require("config.lastplace")
require("config.tabbar")
require("config.winbar")

---
--- Section: Autocmds
---
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
  group = vim.api.nvim_create_augroup("reload-file-static", { clear = true }),
  desc = "Reload buffer on focus",
  callback = function()
    if vim.fn.getcmdwintype() == "" then
      vim.cmd("checktime")
    end
  end,
})

-- show
-- local was_list_enabled = _G.show_invisible_chars
-- vim.api.nvim_create_autocmd("ModeChanged", {
--   pattern = "*:[vV]", -- Entering Visual mode (includes Visual Line and Block)
--   callback = function()
--     was_list_enabled = vim.wo.list
--     vim.wo.list = true
--   end,
-- })
--
-- vim.api.nvim_create_autocmd("ModeChanged", {
--   pattern = "[vV]:*", -- Leaving Visual mode
--   callback = function()
--     vim.wo.list = was_list_enabled
--   end,
-- })

-- vim.api.nvim_create_autocmd({ "CursorHold" }, {
--   group = vim.api.nvim_create_augroup("reload-file-dyanmic", { clear = true }),
--   desc = "Reload buffer on focus",
--   callback = debounce(function()
--     if vim.fn.getcmdwintype() == "" then
--       vim.cmd("checktime")
--     end
--   end, 1000),
-- })

-- restore cursor to file position in previous editing session
-- vim.api.nvim_create_autocmd("BufReadPost", {
--   callback = function(args)
--     local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
--     local line_count = vim.api.nvim_buf_line_count(args.buf)
--     if mark[1] > 0 and mark[1] <= line_count then
--       vim.api.nvim_buf_call(args.buf, function()
--         vim.cmd('normal! g`"zz')
--       end)
--     end
--   end,
-- })

vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("vim-resized", { clear = true }),
  desc = "Resset buffer size on window resize",
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  desc = "Highlight yanked lines",
  callback = function()
    vim.highlight.on_yank()
  end,
})

---
--- Section: Commands
---
--- @param value string
local function print_and_copy(value)
  vim.cmd("call setreg('+', '" .. vim.fn.escape(value, "'") .. "')")
  print('Copied: "' .. value .. '"')
end

vim.api.nvim_create_user_command("BufOnly", function()
  vim.cmd("%bdelete|edit #|normal`")
end, {})

vim.api.nvim_create_user_command("CopyFiletype", function()
  print_and_copy(vim.bo.filetype)
end, {})

vim.api.nvim_create_user_command("CopyAbsolutePath", function()
  print_and_copy(vim.fn.expand("%:~p"))
end, {})

vim.api.nvim_create_user_command("CopyRelativePath", function()
  print_and_copy(vim.fn.fnamemodify(vim.fn.expand("%"), ":~:."))
end, {})

vim.api.nvim_create_user_command("CopyHighlightGroup", function()
  local line = vim.fn.line(".")
  local col = vim.fn.col(".")

  local captures = vim.treesitter.get_captures_at_pos(0, line - 1, col - 1)
  if #captures > 0 then
    vim.notify("treesitter::")
    print_and_copy(captures[#captures].capture)
    return
  end

  local synID = vim.fn.synID(line, col, 1)
  local synName = vim.fn.synIDattr(synID, "name")
  vim.notify("OG colors::")
  print_and_copy(synName)
end, {})

vim.api.nvim_create_user_command("Datetime", function()
  local datetime = os.date("%A, %B, %d, %Y %I:%M%p")
  vim.api.nvim_put({ datetime }, "c", true, true)
end, {})

vim.api.nvim_create_user_command("ToggleDiagnostics", function()
  _G.show_diagnostics = not _G.show_diagnostics
  vim.diagnostic.enable(_G.show_diagnostics)

  --- update winbar
  vim.api.nvim_exec_autocmds("User", { pattern = "RefreshWinbar" })
end, {})

vim.api.nvim_create_user_command("ToggleDiagnosticText", function()
  local config = vim.diagnostic.config()
  if config ~= nil then
    if not config.virtual_text then
      _G.show_diagnostics = true
      vim.diagnostic.enable(true)
      _G.show_diagnostics_text = true
    else
      _G.show_diagnostics_text = false
    end
    vim.diagnostic.config({ virtual_text = _G.show_diagnostics_text })
  end

  --- update winbar
  vim.api.nvim_exec_autocmds("User", { pattern = "RefreshWinbar" })
end, {})

vim.api.nvim_create_user_command("ToggleDiagnosticUnderline", function()
  local config = vim.diagnostic.config()
  if config ~= nil then
    if not config.underline then
      _G.show_diagnostics = true
      vim.diagnostic.enable(true)
      _G.show_diagnostics_underline = true
    else
      _G.show_diagnostics_underline = false
    end
    vim.diagnostic.config({ underline = _G.show_diagnostics_underline })
  end

  --- update winbar
  vim.api.nvim_exec_autocmds("User", { pattern = "RefreshWinbar" })
end, {})

--- @type table<string, boolean>
local excluded_filetypes = {
  ["NeogitStatus"] = true,
  ["NvimTree"] = true,
  ["grug-far"] = true,
  ["no-neck-pain"] = true,
  ["snacks_dashboard"] = true,
  ["spectre_panel"] = true,
  ["toggleterm"] = true,
}

vim.api.nvim_create_user_command("ToggleLineWrap", function()
  _G.enable_line_wrap = not _G.enable_line_wrap

  for _, win_id in ipairs(vim.api.nvim_list_wins()) do
    local buf_id = vim.api.nvim_win_get_buf(win_id)
    local buf_filetype = vim.bo[buf_id].filetype

    if not excluded_filetypes[buf_filetype] then
      vim.api.nvim_set_option_value("wrap", _G.enable_line_wrap, { win = win_id })
      vim.api.nvim_set_option_value("linebreak", _G.enable_line_wrap, { win = win_id })
    end
  end
end, {})

vim.api.nvim_create_user_command("DisableLineWrap", function()
  _G.enable_line_wrap = false

  for _, win_id in ipairs(vim.api.nvim_list_wins()) do
    local buf_id = vim.api.nvim_win_get_buf(win_id)
    local buf_filetype = vim.bo[buf_id].filetype

    if not excluded_filetypes[buf_filetype] then
      vim.api.nvim_set_option_value("wrap", _G.enable_line_wrap, { win = win_id })
      vim.api.nvim_set_option_value("linebreak", _G.enable_line_wrap, { win = win_id })
    end
  end
end, {})

vim.api.nvim_create_user_command("ToggleInvisibleChars", function()
  _G.show_invisible_chars = not _G.show_invisible_chars
  vim.opt.list = _G.show_invisible_chars
end, {})

vim.api.nvim_create_user_command("ToggleInlayHints", function()
  _G.show_inlay_hints = not _G.show_inlay_hints
  vim.lsp.inlay_hint.enable(_G.show_inlay_hints)
end, {})

---
--- personal plugin START
---
--- @type table<string, boolean>
local is_affected_by_line_numbers = {
  ["NeogitStatus"] = true,
  ["NvimTree"] = true,
  ["grug-far"] = true,
  ["help"] = true,
  ["neo-tree"] = true,
  ["no-neck-pain"] = true,
  ["oil"] = false,
  ["qf"] = true,
  ["snacks_dashboard"] = true,
  ["spectre_panel"] = true,
  ["toggleterm"] = true,
}

local function set_line_numbers(nu, rnu)
  local wins = vim.api.nvim_list_wins()

  local saved = {}
  for _, win in ipairs(wins) do
    saved[win] = vim.fn.winsaveview()
  end

  for _, win in ipairs(wins) do
    local buf = vim.api.nvim_win_get_buf(win)
    local ft = vim.bo[buf].filetype
    if not is_affected_by_line_numbers[ft] then
      vim.api.nvim_set_option_value("number", nu, { win = win })
      vim.api.nvim_set_option_value("relativenumber", rnu, { win = win })
    end
  end

  vim.cmd("e!")
  vim.schedule(function()
    for _, win in ipairs(wins) do
      vim.fn.winrestview(saved[win])
    end
  end)
end


vim.api.nvim_create_user_command("HideLineNumbers", function()
  set_line_numbers(false, false)
end, {})

vim.api.nvim_create_user_command("ShowLineNumbers", function()
  set_line_numbers(true, false)
end, {})

vim.api.nvim_create_user_command("ShowRelativeLineNumbers", function()
  set_line_numbers(true, true)
end, {})

---
--- personal plugin END
---

vim.api.nvim_create_user_command("ToggleCursorLine", function()
  _G.show_cursorline = not _G.show_cursorline
  vim.opt.cursorline = _G.show_cursorline
end, {})

---
--- Section: Diagnostics
---
vim.diagnostic.config({
  float = { border = "rounded" },
  -- signs = false,
  signs = {
    -- NOTE: if you want signs
    text = {
      [vim.diagnostic.severity.ERROR] = "", --signs.icons.square,
      [vim.diagnostic.severity.HINT] = "", --signs.icons.square,
      [vim.diagnostic.severity.INFO] = "", --signs.icons.square,
      [vim.diagnostic.severity.WARN] = "", --signs.icons.square,
    },
    -- NOTE: if you want to highlight the number line
    -- numhl = {
    --   [vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
    --   [vim.diagnostic.severity.HINT] = "DiagnosticSignHint",
    --   [vim.diagnostic.severity.INFO] = "DiagnosticSignInfo",
    --   [vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
    -- },
  },
  underline = _G.show_diagnostics_underline,
  virtual_text = _G.show_diagnostics_text,
  virtual_lines = false,
})
vim.diagnostic.enable(_G.show_diagnostics)

---
--- Section: Filetypes
---
vim.filetype.add({
  extension = {
    env = "sh",
    gleam = "gleam",
    mdc = "mdc",
    mdx = "mdx",
    templ = "templ",
  },
  filename = {
    [".envrc"] = "sh",
    ["Brewfile"] = "sh",
    ["go.mod"] = "gomod",
    ["go.sum"] = "gosum",
  },
  pattern = {
    [".env%..*"] = "sh",
  },
})
