local M = {}

local is_work = vim.env.USER == "jelsesiy"

M.is_cws = function() return vim.uv.fs_stat("/etc/dpe-workspace") end

M.ai_acp_tool = function()
  if is_work then
    return "claude-agent-acp"
  else
    return "opencode-acp"
  end
end

M.linters = function()
  local common = {
    dockerfile = { "hadolint" },
    go = { "golangcilint" },
    sh = { "shellcheck" },
    sql = { "sqlfluff" },
    yaml = { "yamllint" },
  }

  if is_work then
    local terraform = { "tflint", "tfsec" }
    table.insert(common, terraform)
  end

  return common
end

M.lsp_servers = function()
  local common = {
    "bashls",
    "dockerls",
    "docker_compose_language_service",
    "ruff",

    -- "jdtls" # managed via nvim-jdtls ft
    -- "rust_analyzer" # managed via rustaceanvim
  }

  if is_work then
    table.insert(common, "terraformls")
  else
    table.insert(common, "zls")
  end

  return common
end

return M
