local settings = { HIK = false }
local machine_config = vim.fs.joinpath(vim.fn.stdpath("config"), "local.lua")

if vim.uv.fs_stat(machine_config) then
  local overrides = dofile(machine_config)
  assert(type(overrides) == "table", "local.lua must return a table")
  settings = vim.tbl_extend("force", settings, overrides)
end

assert(type(settings.HIK) == "boolean", "HIK in local.lua must be true or false")
return settings
