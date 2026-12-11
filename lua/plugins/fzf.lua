return {
  {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    opts = {
      defaults = { file_icons = false },
    },
    keys = {
      { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Search project text" },
      { "<leader>ft", "<cmd>FzfLua tags<cr>", desc = "Search project tags" },
      { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Find open buffers" },
    },
  },
}
