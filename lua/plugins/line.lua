return {
  { "nvim-lualine/lualine.nvim", enabled = false },

  {
    "nvim-mini/mini.statusline",
    lazy = false,
    priority = 800,
    config = function()
      local SEP_R = ""
      local SEP_L = ""

      local MODE_HL = {
        n = "SLNormal",
        no = "SLNormal",
        i = "SLInsert",
        ic = "SLInsert",
        v = "SLVisual",
        V = "SLVisual",
        ["\22"] = "SLVisual",
        s = "SLVisual",
        S = "SLVisual",
        R = "SLReplace",
        Rv = "SLReplace",
        c = "SLCommand",
        cv = "SLCommand",
        t = "SLTerminal",
      }
      local MODE_SEP = {
        n = "SLNormalSep",
        no = "SLNormalSep",
        i = "SLInsertSep",
        ic = "SLInsertSep",
        v = "SLVisualSep",
        V = "SLVisualSep",
        ["\22"] = "SLVisualSep",
        s = "SLVisualSep",
        S = "SLVisualSep",
        R = "SLReplaceSep",
        Rv = "SLReplaceSep",
        c = "SLCommandSep",
        cv = "SLCommandSep",
        t = "SLTerminalSep",
      }
      local MODE_LABEL = {
        n = "RW",
        no = "RO",
        i = "**",
        ic = "**",
        v = "V",
        V = "VV",
        ["\22"] = "VX",
        s = "S",
        S = "SL",
        R = "RA",
        Rv = "RV",
        c = "λ",
        cv = "EX",
        t = "λλ",
      }

      local function active()
        local mode = vim.fn.mode()
        local mhl = MODE_HL[mode] or "SLOther"
        local msep = MODE_SEP[mode] or "SLOtherSep"
        local label = MODE_LABEL[mode] or mode

        local git = ""
        local branch = vim.b.gitsigns_head
        if branch and branch ~= "" then
          git = "%#SLGit#  " .. branch .. " "
        end

        local d, diag, has_d = vim.diagnostic.count(0), "", false
        if (d[1] or 0) > 0 then
          diag = diag .. "%#SLError# " .. d[1] .. " "
          has_d = true
        end
        if (d[2] or 0) > 0 then
          diag = diag .. "%#SLWarn# " .. d[2] .. " "
          has_d = true
        end
        if (d[3] or 0) > 0 then
          diag = diag .. "%#SLInfo# " .. d[3] .. " "
          has_d = true
        end

        local ft = vim.bo.filetype
        local ft_str = ft ~= "" and ("%#SLFiletype# " .. ft .. " ") or ""
        local diag_sep = has_d and ("%#SLDiagSep#" .. SEP_L) or ""

        return table.concat({
          "%#" .. mhl .. "# " .. label .. " ",
          "%#" .. msep .. "#" .. SEP_R,
          "%#SLFile#",
          git,
          "%#SLFile# %f %m ",
          "%#SLFileSep#" .. SEP_R,
          "%#SLMid#%=",
          diag_sep,
          diag,
          ft ~= "" and ("%#SLDiagSep#" .. SEP_L) or "",
          ft_str,
          "%#SLPosSep#" .. SEP_L,
          "%#SLPosEnd# %l:%c ",
        })
      end

      require("mini.statusline").setup({
        content = {
          active = active,
          inactive = function()
            return "%#SLMid# %f %m%="
          end,
        },
        use_icons = true,
        set_vim_settings = false,
      })

      vim.opt.laststatus = 3
    end,
  },
}
