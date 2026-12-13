return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    },
    lazy = false,
    opts = {
      enable_git_status = vim.fn.executable("git") == 1,
      default_component_configs = {
        icon = { folder_closed = "+", folder_open = "-", folder_empty = ".", default = " " },
      },
      filesystem = {
        hijack_netrw_behavior = "disabled",
        filtered_items = { hide_gitignored = false },
      },
    },
    keys = {
      { "<leader>fe", "<cmd>Neotree filesystem toggle<cr>", desc = "Toggle file tree (Neo-tree)" },
    },
  },
}
