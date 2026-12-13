local settings = require("config.settings")
local data_path = vim.fn.stdpath("data")
local github_url = "https://github.com/%s.git"
local options = {
  root = vim.fs.joinpath(data_path, "lazy"),
  spec = { { import = "plugins" } },
  git = { url_format = github_url },
  rocks = { enabled = false },
}

local function bootstrap(lazy_path, lazy_entry)
  if vim.fn.executable("git") == 0 then
    error("lazy.nvim requires Git on PATH")
  end

  vim.fn.mkdir(options.root, "p")
  local staging_path, staging_error = vim.uv.fs_mkdtemp(vim.fs.joinpath(data_path, ".lazy-bootstrap-XXXXXX"))
  if not staging_path then
    error("Could not create a directory for lazy.nvim: " .. staging_error)
  end

  -- Git maintenance must not write to the staging path after it has been renamed.
  local output = vim.fn.system({
    "git", "-c", "maintenance.auto=false", "-c", "gc.auto=0",
    "clone", "--filter=blob:none", "--branch=stable",
    github_url:format("folke/lazy.nvim"), staging_path,
  })
  if vim.v.shell_error ~= 0 then
    vim.fn.delete(staging_path, "rf")
    error("Could not clone lazy.nvim:\n" .. output)
  end

  -- Publish the completed clone so another startup cannot load a partial checkout.
  local installed, install_error = vim.uv.fs_rename(staging_path, lazy_path)
  if not installed then
    vim.fn.delete(staging_path, "rf")
    if not vim.uv.fs_stat(lazy_entry) then
      error("Could not install lazy.nvim at " .. lazy_path .. ": " .. install_error)
    end
  end
end

local function is_within(path, root)
  if vim.fn.has("win32") == 1 then
    path, root = path:lower(), root:lower()
  end
  return path == root or vim.startswith(path, root .. "/")
end

local plugin_root = options.root
if settings.HIK then
  -- Local plugins skip the usual installation step that creates the data directory.
  vim.fn.mkdir(data_path, "p")
  local configured = settings.hik_plugins_dir
  if configured == nil then
    configured = vim.fs.joinpath(data_path, "hik-plugins")
  end
  assert(
    type(configured) == "string" and vim.trim(configured) ~= "",
    "hik_plugins_dir must be a non-empty path"
  )
  plugin_root = vim.fs.normalize(vim.fn.fnamemodify(configured, ":p"))

  local hik_state = vim.fs.joinpath(vim.fn.stdpath("state"), "lazy-hik")
  local managed_root = vim.fs.joinpath(hik_state, "managed")
  assert(
    not is_within(plugin_root, options.root) and not is_within(plugin_root, managed_root),
    "Choose an extraction directory outside the lazy.nvim managed directories"
  )
  options.root = managed_root
  options.lockfile = vim.fs.joinpath(hik_state, "lazy-lock.json")
  options.state = vim.fs.joinpath(hik_state, "state.json")
  options.readme = { root = vim.fs.joinpath(hik_state, "readme") }
  options.pkg = { enabled = false, cache = vim.fs.joinpath(hik_state, "pkg-cache.lua") }
  -- The empty substring matches every declared plugin URL.
  options.dev = { path = plugin_root, patterns = { "" }, fallback = false }
  options.install = { missing = false }
  options.checker = { enabled = false }
  options.local_spec = false
end

local lazy_path = vim.fs.joinpath(plugin_root, "lazy.nvim")
local lazy_entry = vim.fs.joinpath(lazy_path, "lua", "lazy", "init.lua")
if not vim.uv.fs_stat(lazy_entry) then
  if settings.HIK then
    error("HIK: extract the lazy.nvim ZIP so this file exists:\n" .. lazy_entry)
  end
  bootstrap(lazy_path, lazy_entry)
end

vim.opt.runtimepath:prepend(lazy_path)
local lazy = require("lazy")
lazy.setup(options)

if settings.HIK then
  local missing = {}
  for _, plugin in ipairs(lazy.plugins()) do
    if vim.fn.isdirectory(plugin.dir) == 0 then
      missing[#missing + 1] = plugin.name
    end
  end
  if #missing > 0 then
    table.sort(missing)
    vim.notify(
      "HIK: extract missing plugins into " .. plugin_root .. ": " .. table.concat(missing, ", "),
      vim.log.levels.WARN
    )
  end
end
