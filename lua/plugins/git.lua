return {
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Neogit" },
      { "<leader>gc", "<cmd>Neogit commit<cr>", desc = "Neogit commit" },
      { "<leader>gp", "<cmd>Neogit push<cr>", desc = "Neogit push" },
      { "<leader>gl", "<cmd>Neogit pull<cr>", desc = "Neogit pull" },
      { "<leader>gb", "<cmd>Neogit branch<cr>", desc = "Neogit branch" },
    },
    opts = {
      integrations = { diffview = true, snacks = false, telescope = false },
      graph_style = "unicode",
      popup = { kind = "split" },
      signs = { hunk = { "", "" }, item = { "▶", "▼" }, section = { "▶", "▼" } },

      commit_editor = {
        kind = "split",
        show_staged_diff = true,
        staged_diff_split_kind = "split",
      },

      status = {
        show_head_commit_hash = true,
        recent_commit_count = 10,
        head_padding = 2,
        mode_padding = 2,
        mode_text = {
          M = "modified",
          N = "new file",
          A = "added",
          D = "deleted",
          C = "copied",
          U = "updated",
          R = "renamed",
          DD = "unmerged",
          AU = "unmerged",
          UD = "unmerged",
          UA = "unmerged",
          DU = "unmerged",
          AA = "unmerged",
          UU = "unmerged",
          ["?"] = "",
        },
      },
    },
  },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diffview open" },
      { "<leader>gD", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = {
        default = { layout = "diff2_horizontal" },
        merge_tool = { layout = "diff3_horizontal", disable_diagnostics = true },
      },
      file_panel = { listing_style = "tree", win_config = { width = 35 } },
    },
  },
}
