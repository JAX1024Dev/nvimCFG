return {
  {
    "preservim/tagbar",
    cmd = { "TagbarToggle", "TagbarOpen" },
    init = function()
      vim.g.tagbar_ctags_bin = require("config.settings").ctags or "ctags"
    end,
    keys = {
      { "<leader>co", "<cmd>TagbarToggle<cr>", desc = "Toggle code outline" },
    },
  },
}
