return {
  {
    "Reddimus/lazyvcs.nvim",
    version = "^0.14",
    cond = vim.fn.has("nvim-0.11") == 1,
    main = "lazyvcs",
    cmd = "LazyVCS",
    event = { "BufReadPost", "BufNewFile", "BufReadCmd lazyvcs://compare/*" },
    opts = {},
  },
}
