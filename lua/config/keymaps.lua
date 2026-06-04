local map = function(mode, lhs, rhs, opts)
  opts = opts or {}
  opts.silent = opts.silent ~= false
  vim.keymap.set(mode, lhs, rhs, opts)
end

--- Aerial ---
map("n", "<leader>cs", "<cmd>AerialToggle<cr>", { desc = "Aerial (Symbols)" })
map("n", "[[", "<cmd>AerialPrev<cr>", { desc = "Prev symbol" })
map("n", "]]", "<cmd>AerialNext<cr>", { desc = "Next symbol" })
map("n", "<leader>cn", "<cmd>AerialNavToggle<cr>", { desc = "Aerial nav" })

--- Neogen ---
map("n", "<leader>cD", ":lua require('neogen').generate()<CR>", { desc = "Generate docstring" })

--- Tab Out ---
map("i", "<Tab>", function()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local line = vim.api.nvim_get_current_line()
  local next_char = line:sub(col + 1, col + 1)
  local closing = { [")"] = true, ["]"] = true, ["}"] = true, ["'"] = true, ['"'] = true, ["`"] = true }

  -- NOTE: missing rust, gleam, elixir and ig ruby?
  if vim.bo.filetype == "zig" then
    closing["|"] = true
  end

  if closing[next_char] then
    vim.api.nvim_win_set_cursor(0, { row, col + 1 })
  else
    vim.api.nvim_feedkeys("\t", "n", false)
  end
end, { desc = "Jump past delimiter or indent" })

--- Transparent ---
map("n", "<F2>", function()
  vim.g.transparent = not vim.g.transparent
  if vim.g.transparent then
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
  else
    vim.cmd.colorscheme("dracula")
  end
end, { desc = "Toggle transparent background" })
