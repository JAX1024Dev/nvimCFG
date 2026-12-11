return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      icons = { mappings = false },
      replace = { key = { { "^<Space>$", "Space" } } },
      spec = {
        { "<leader>c", group = "Code navigation" },
        { "<leader>f", group = "Find" },
      },
    },
    keys = {
      { "<leader>?", "<cmd>WhichKey<cr>", desc = "Show keymaps" },
    },
  },
}
