local M = {}

M.setup = function(opts)
  require("diffbandit").setup(opts or {})
end

return M

