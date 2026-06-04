return {
  { "folke/tokyonight.nvim", enabled = false },
  { "catppuccin/nvim", enabled = false },
  {
    "Mofiqul/dracula.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("dracula").setup({
        colors = {
          pink = "#c084fc",
          bright_magenta = "#e879f9",
          purple = "#a855f7",
        },
      })
      vim.cmd.colorscheme("dracula")
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "dracula" },
  },
}
