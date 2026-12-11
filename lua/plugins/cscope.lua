return {
  {
    "dhananjaylatkar/cscope_maps.nvim",
    main = "cscope_maps",
    cmd = { "Cs", "Cscope", "Cstag", "CsPrompt", "CsStackView" },
    dependencies = { "ibhagwan/fzf-lua" },
    opts = {
      disable_maps = true,
      cscope = {
        picker = "fzf-lua",
        db_build_cmd = { args = { "-Rbqk" } },
        project_rooter = { enable = true },
        tag = { keymap = false },
      },
    },
    keys = {
      { "<leader>cb", "<cmd>Cs db build<cr>", desc = "Build Cscope index" },
      { "<leader>cs", "<cmd>Cs f s<cr>", desc = "Find Cscope symbol" },
      { "<leader>cc", "<cmd>Cs f c<cr>", desc = "Find callers" },
      { "<leader>cd", "<cmd>Cs f d<cr>", desc = "Find called functions" },
    },
  },
}
