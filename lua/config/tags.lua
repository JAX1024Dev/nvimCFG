local uv = vim.uv
local ctags = require("config.settings").ctags or "ctags"

local function build_tags()
  if vim.fn.executable(ctags) == 0 then
    vim.notify("Install Universal Ctags or set its path in local.lua", vim.log.levels.ERROR)
    return
  end

  local cwd = vim.fn.getcwd()
  local destination = vim.fs.joinpath(cwd, "tags")
  local fd, staging_path = uv.fs_mkstemp(vim.fs.joinpath(cwd, ".nvim-tags-XXXXXX"))
  if not fd then
    vim.notify("Could not create a temporary tags file: " .. staging_path, vim.log.levels.ERROR)
    return
  end
  uv.fs_close(fd)

  local args = {
    ctags, "-R", "--exclude=.git", "--exclude=.svn",
    "--exclude=.nvim-tags-*", "--tag-relative=yes", "-f", staging_path, ".",
  }
  local started, err = pcall(vim.system, args, { cwd = cwd, text = true }, vim.schedule_wrap(function(result)
    local published, publish_error
    if result.code == 0 then
      published, publish_error = uv.fs_rename(staging_path, destination)
    end
    if published then
      vim.notify("Ctags index updated: " .. destination)
    else
      uv.fs_unlink(staging_path)
      local detail = publish_error or vim.trim(result.stderr or "")
      vim.notify("Ctags failed (" .. result.code .. "): " .. detail, vim.log.levels.ERROR)
    end
  end))
  if not started then
    uv.fs_unlink(staging_path)
    vim.notify("Could not start Ctags: " .. err, vim.log.levels.ERROR)
  end
end

vim.api.nvim_create_user_command("CtagsBuild", build_tags, { desc = "Build tags in the working directory" })
vim.keymap.set("n", "<leader>ct", "<cmd>CtagsBuild<cr>", { desc = "Build Ctags index" })
