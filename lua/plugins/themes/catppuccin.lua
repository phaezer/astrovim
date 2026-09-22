---@type LazySpec
return {
  "catppuccin/nvim",
  name = "catppuccin",
  opts = {
    flavour = "frappe",
    styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
      comments = { "italic" },
      conditionals = { "italic" },
      loops = { "italic " },
      -- functions = { "bold" },
      -- keywords = { "italic" },
      -- strings = {},
      -- variables = {},
      -- numbers = {},
      -- booleans = { "bold" },
      -- properties = {},
      -- types = { "bold" },
      -- operators = {},
    },
    highlight_overrides = {
      all = function(colors)
        return {
          ["@property"] = { fg = colors.sapphire },
        }
      end,
    },
  },
  init = function()
    local hl = require "colors.highlights"
    local palettes = {
      catppuccin = function() return require "catppuccin.palettes.frappe" end,
      ["catppuccin-frappe"] = function() return require "catppuccin.palettes.frappe" end,
      ["catppuccin-latte"] = function() return require "catppuccin.palettes.latte" end,
      ["catppuccin-macchiato"] = function() return require "catppuccin.palettes.macchiato" end,
      ["catppuccin-mocha"] = function() return require "catppuccin.palettes.mocha" end,
    }

    for theme, palette_fn in pairs(palettes) do
      hl.patch_theme(theme, function()
        local plt = palette_fn()

        local git = {
          added = { fg = plt.green },
          conflict = { fg = plt.muave },
          deleted = { fg = plt.red },
          modified = { fg = plt.blue },
          ignored = { fg = plt.subtext1 },
          untracked = { fg = plt.subtext0 },
        }

        return {
          rainbow = {
            base = plt.blue,
            bg = plt.base,
            fg = plt.base,
            bg_alpha = 0.3,
            fg_alpha = 0.7,
          },
          groups = {
            -- cursors
            nCursor = { fg = plt.surface0, bg = plt.blue },
            iCursor = { bg = plt.green, fg = plt.surface0 },

            BufferlineActive = { fg = plt.sky, bg = plt.surface0, bold = true },
            BufferlineInactive = { fg = plt.subtext1, bg = plt.base },
            -- NeoTree colors
            NeoTreeGitAdded = git.added,
            NeoTreeGitConflict = git.conflict,
            NeoTreeGitDeleted = git.deleted,
            NeoTreeGitModified = git.modified,
          },
        }
      end)
    end
  end,
}
