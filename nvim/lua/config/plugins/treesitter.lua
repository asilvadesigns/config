local M = {}

local parsers = {
  "bash",
  "c",
  "cpp",
  "css",
  "dockerfile",
  "fish",
  "gitcommit",
  "gitignore",
  "go",
  "gomod",
  "gosum",
  "hlsl",
  "html",
  "javascript",
  "jsdoc",
  "json",
  "lua",
  "luadoc",
  "make",
  "markdown",
  "markdown_inline",
  "objc",
  "odin",
  "python",
  "regex",
  "rust",
  "scss",
  "slang",
  "sql",
  "swift",
  "templ",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
  "zig",
}

local enabled = {}
for _, lang in ipairs(parsers) do
  enabled[lang] = true
end

local function start(bufnr)
  if not vim.api.nvim_buf_is_loaded(bufnr) then
    return
  end

  local filetype = vim.bo[bufnr].filetype
  local buftype = vim.bo[bufnr].buftype

  if filetype == "" or filetype == "bigfile" or buftype ~= "" then
    return
  end

  local lang = vim.treesitter.language.get_lang(filetype) or filetype
  if not enabled[lang] then
    return
  end

  pcall(vim.treesitter.start, bufnr, lang)
end

M.setup = function()
  vim.treesitter.language.register("markdown", "mdc")
  vim.treesitter.language.register("markdown", "mdx")

  local plugin = require("nvim-treesitter")
  local installed = {}

  for _, lang in ipairs(plugin.get_installed("parsers")) do
    installed[lang] = true
  end

  local missing = {}
  for _, lang in ipairs(parsers) do
    if not installed[lang] then
      missing[#missing + 1] = lang
    end
  end

  if #missing > 0 then
    plugin.install(missing, { summary = true })
  end

  local group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true })

  vim.api.nvim_create_autocmd("FileType", {
    group = group,
    callback = function(event)
      start(event.buf)
    end,
  })

  -- Files may already be open when the deferred startup event fires.
  for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
    start(bufnr)
  end
end

return M
