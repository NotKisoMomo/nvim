return {
  {
    "nvim-mini/mini.pairs",
    opts = { modes = { insert = true, command = false, terminal = false } },
    config = function(_, opts)
      require("mini.pairs").setup(opts)
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "zig",
        callback = function()
          MiniPairs.map_buf(0, "i", "|", {
            action = "closeopen",
            pair = "||",
            neigh_pattern = "[^\\].",
            register = { cr = false },
          })
        end,
      })
    end,
  },

  {
    "nvim-mini/mini.surround",
    opts = {
      mappings = {
        add = "ms",
        delete = "md",
        replace = "mr",
        find = "mf",
        find_left = "mF",
        highlight = "mh",
        update_n_lines = "mn",
      },
    },
  },

  { "nvim-mini/mini.comment", opts = {} },

  {
    "nvim-mini/mini.move",
    opts = {
      mappings = {
        left = "<A-h>",
        right = "<A-l>",
        down = "<A-j>",
        up = "<A-k>",
        line_left = "<A-h>",
        line_right = "<A-l>",
        line_down = "<A-j>",
        line_up = "<A-k>",
      },
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
      sign_priority = 6,
      preview_config = { border = "none" },
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map("n", "]h", gs.next_hunk, "Next hunk")
        map("n", "[h", gs.prev_hunk, "Prev hunk")
        map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
        map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
        map("n", "<leader>hS", gs.stage_buffer, "Stage buffer")
        map("n", "<leader>hu", gs.undo_stage_hunk, "Unstage hunk")
        map("n", "<leader>hR", gs.reset_buffer, "Reset buffer")
        map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
        map("n", "<leader>hb", function()
          gs.blame_line({ full = true })
        end, "Blame line")
        map("n", "<leader>hd", gs.diffthis, "Diff this")
      end,
    },
  },

  {
    "nvim-treesitter/nvim-treesitter-context",
    enabled = true,
    opts = {
      enable = true,
      max_lines = 1,
      trim_scope = "outer",
      separator = "─",
      mode = "cursor",
    },
    config = function(_, opts)
      require("treesitter-context").setup(opts)
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "markdown", "help" },
        callback = function()
          require("treesitter-context").disable()
        end,
      })
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "*" },
        callback = function()
          if vim.bo.filetype ~= "markdown" and vim.bo.filetype ~= "help" then
            require("treesitter-context").enable()
          end
        end,
      })
    end,
  },

  {
    "folke/which-key.nvim",
    opts = {
      preset = "helix",
      delay = 300,
      win = { border = "none", padding = { 1, 2 } },
      icons = { rules = false, separator = " " },
      spec = {
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>gh", group = "hunks" },
        { "<leader>l", group = "lsp" },
        { "<leader>u", group = "ui" },
        { "<leader>b", group = "buffer" },
        { "<leader>x", group = "diagnostics" },
        { "<leader>o", group = "org" },
        { "<leader>oi", group = "org insert" },
        { "<leader>or", group = "org refile" },
        { "<leader>ox", group = "org clock" },
      },
    },
  },

  {
    "folke/trouble.nvim",
    opts = {
      modes = { diagnostics = { auto_open = false, auto_close = true } },
      win = { border = "none" },
    },
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics" },
      { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Location List" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List" },
    },
  },

  {
    "jakewvincent/mkdnflow.nvim",
    ft = { "markdown", "mdx", "mkd", "markdown.pandoc" },
    config = function()
      require("mkdnflow").setup({})
    end,
  },
}
