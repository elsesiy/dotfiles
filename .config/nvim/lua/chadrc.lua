---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "catppuccin",
  transparency = true,
}

M.ui = {
  statusline = {
    theme = "minimal",
  },
  tabufline = {
    enabled = false,
  },
}

M.lsp = {
  signature = false,
}

return M
