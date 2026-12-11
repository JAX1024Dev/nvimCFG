local settings = require("config.settings")
local github_prefix = "https://github.com"
local repo_suffix = ".git"
local plugin_directory = "lazy"

if settings.HIK then
  local prefix = settings.github_prefix
  assert(
    type(prefix) == "string" and prefix:match("^https?://[^/]+") and not prefix:find("[%s?#]"),
    "HIK requires github_prefix in local.lua (for example, https://hikhub.com)"
  )
  github_prefix = prefix:gsub("/+$", "")
  repo_suffix = ""
  -- Each mirror keeps its own checkouts so lazy.nvim sees consistent origins.
  plugin_directory = "lazy-hik-" .. vim.fn.sha256(github_prefix):sub(1, 12)
end

local url_format = github_prefix:gsub("%%", "%%%%") .. "/%s" .. repo_suffix
local data_path = vim.fn.stdpath("data")
local lazy_root = vim.fs.joinpath(data_path, plugin_directory)
local lazy_path = vim.fs.joinpath(lazy_root, "lazy.nvim")
local lazy_entry = vim.fs.joinpath(lazy_path, "lua", "lazy", "init.lua")

if not vim.uv.fs_stat(lazy_entry) then
  if vim.fn.executable("git") == 0 then
    error("lazy.nvim requires Git on PATH")
  end

  vim.fn.mkdir(lazy_root, "p")
  local staging_path, staging_error = vim.uv.fs_mkdtemp(vim.fs.joinpath(data_path, ".lazy-bootstrap-XXXXXX"))
  if not staging_path then
    error("Could not create a directory for lazy.nvim: " .. staging_error)
  end

  -- Git maintenance must not write to the staging path after it has been renamed.
  local output = vim.fn.system({
    "git", "-c", "maintenance.auto=false", "-c", "gc.auto=0",
    "clone", "--filter=blob:none", "--branch=stable",
    url_format:format("folke/lazy.nvim"), staging_path,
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

vim.opt.runtimepath:prepend(lazy_path)

require("lazy").setup({
  root = lazy_root,
  spec = { { import = "plugins" } },
  git = { url_format = url_format },
  rocks = { enabled = false },
})
