return {
  {
    "saghen/blink.cmp",
    dependencies = {
      "ribru17/blink-cmp-spell",
      "Kaiser-Yang/blink-cmp-dictionary",
    },
    opts = {
      appearance = {
        kind_icons = (function()
          local ok, icons = pcall(require, "mini.icons")
          if not ok then
            return {}
          end
          local kind_icons = {}
          for _, kind in ipairs({
            "Class",
            "Color",
            "Constant",
            "Constructor",
            "Enum",
            "EnumMember",
            "Event",
            "Field",
            "File",
            "Folder",
            "Function",
            "Interface",
            "Keyword",
            "Method",
            "Module",
            "Operator",
            "Property",
            "Reference",
            "Snippet",
            "Struct",
            "Text",
            "TypeParameter",
            "Unit",
            "Value",
            "Variable",
          }) do
            local icon = icons.get("lsp", kind)
            if icon then
              kind_icons[kind] = icon
            end
          end
          return kind_icons
        end)(),
      },

      sources = {
        default = { "lsp", "path", "snippets", "buffer", "spell", "dictionary" },
        providers = {
          spell = {
            name = "Spell",
            module = "blink-cmp-spell",
            enabled = function()
              return vim.wo.spell
            end,
          },
          dictionary = {
            name = "Dict",
            module = "blink-cmp-dictionary",
            min_keyword_length = 3,
            max_items = 8,
            opts = {
              dictionary_directories = { vim.fn.stdpath("config") .. "/dictionary" },
            },
          },
        },
      },

      completion = {
        ghost_text = { enabled = false },
        menu = {
          draw = {
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
            },
            components = {
              kind_icon = {
                text = function(ctx)
                  if ctx.kind == "Dict" then
                    return " 󰘝 "
                  end
                  local ok, icons = pcall(require, "mini.icons")
                  if ok then
                    local icon = icons.get("lsp", ctx.kind)
                    return icon and (" " .. icon .. " ") or (" " .. ctx.kind_icon .. " ")
                  end
                  return " " .. ctx.kind_icon .. " "
                end,
                highlight = function(ctx)
                  return "BlinkKind" .. ctx.kind
                end,
              },
            },
          },
        },
      },
    },

    config = function(_, opts)
      require("blink.cmp").setup(opts)
    end,
  },

  { "saghen/blink.compat", lazy = true, version = false },

  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      opts.sources.compat = nil
      return opts
    end,
  },
}
