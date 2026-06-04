return {
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = { "harper_ls" },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        markdownlint = {
          cmd = vim.fn.expand("~/.local/share/nvim/mason/bin/markdownlint-cli2"),
          args = { "--config", vim.fn.expand("~/.markdownlint.json"), "--" },
        },
      },
    },
  },
}
