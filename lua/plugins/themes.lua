local hl = require "colors.highlights"

---@type LazySpec
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "frappe",
      styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
        -- comments = {}, -- Change the style of comments
        conditionals = { "italic" },
        -- loops = {},
        functions = { "bold" },
        -- keywords = {},
        -- strings = {},
        -- variables = {},
        -- numbers = {},
        -- booleans = {},
        -- properties = {},
        types = { "bold" },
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
      local palettes = {
        catppuccin = function() return require "catppuccin.palettes.frappe" end,
        ["catppuccin-frappe"] = function() return require "catppuccin.palettes.frappe" end,
        ["catppuccin-latte"] = function() return require "catppuccin.palettes.latte" end,
        ["catppuccin-macchiato"] = function() return require "catppuccin.palettes.macchiato" end,
        ["catppuccin-mocha"] = function() return require "catppuccin.palettes.mocha" end,
      }

      for theme, pallete_fn in pairs(palettes) do
        hl.patch_theme(theme, function()
          local palette = pallete_fn()

          local git = {
            added = { fg = palette.green },
            confict = { fg = palette.muave },
            deleted = { fg = palette.red },
            modified = { fg = palette.blue },
            ignored = { fg = palette.subtext1 },
            untracked = { fg = palette.subtext0 },
          }

          return {
            rainbow = {
              base = palette.blue,
              bg = palette.base,
              fg = palette.base,
              bg_alpha = 0.3,
              fg_alpha = 0.7,
            },
            groups = {
              BufferlineActive = { fg = palette.sky, bg = palette.surface0, bold = true },
              BufferlineInactive = { fg = palette.subtext1, bg = palette.base },
              -- NeoTree colors
              NeoTreeGitAdded = git.added,
              NeoTreeGitConflict = git.confict,
              NeoTreeGitDeleted = git.deleted,
              NeoTreeGitModified = git.modified,
              -- Oil git colors
              OilGitAdded = git.added,
              OilGitModified = git.modified,
              OilGitRenamed = git.renamed,
              OilGitUntracked = git.untracked,
              OilGitIgnored = git.ignored,
            },
          }
        end)
      end
    end,
  },

  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,
    opts = {
      variant = "moon",
    },
    init = function()
      local palette = require "rose-pine.palette"
      hl.patch_theme("rose-pine", function()
        return {
          rainbow = {
            bg = palette.base,
            fg = palette.text,
            bg_alpha = 0.1,
          },
          groups = {
            BufferlineActive = { fg = palette.rose, bg = palette.overlay, bold = true },
            BufferlineInactive = { fg = palette.foam, bg = palette.base },
            -- NeoTree colors
            NeoTreeGitAdded = { fg = palette.pine },
            NeoTreeGitConflict = { fg = palette.iris },
            NeoTreeGitDeleted = { fg = palette.love },
            NeoTreeGitModified = { fg = palette.gold },
            -- Oil git colors
            OilGitAdded = { fg = palette.pine },
            OilGitModified = { fg = palette.gold },
            OilGitRenamed = { fg = palette.gold },
            OilGitUntracked = { fg = palette.muted },
            OilGitIgnored = { fg = palette.subtle },
          },
        }
      end)
    end,
  },

  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "storm",
      styles = {
        comments = { italic = false },
        functions = { italic = false },
      },
    },
    init = function()
      local palettes = {
        tokyonight = "tokyonight.colors.storm",
        ["tokyonight-night"] = "tokyonight.colors.night",
        ["tokyonight-day"] = "tokyonight.colors.day",
        ["tokyonight-moon"] = "tokyonight.colors.moon",
        ["tokyonight-storm"] = "tokyonight.colors.storm",
      }
      for name, palette in pairs(palettes) do
        hl.patch_theme(name, function()
          local plt = require(palette)
          -- day palette is a fund
          if type(plt) == "function" then plt = plt() end

          local git = {
            added = { fg = plt.git.add },
            conflict = { fg = plt.git.add },
            modified = { fg = plt.git.change },
            deleted = { fg = plt.git.delete },
            untracked = { fg = plt.git.untracked },
            ignored = { fg = plt.git.ignored },
            renamed = { fg = plt.git.rename },
          }

          return {
            rainbow = {
              base = plt.blue,
              bg = plt.bg,
              fg = plt.bg,
              bg_alpha = 0.2,
              fg_alpha = 0.5,
            },
            groups = {
              -- cursors
              nCursor = { fg = plt.bg_dark1, bg = plt.blue },
              iCursor = { bg = plt.green, fg = plt.bg_dark1 },
              -- NeoTree colors
              NeoTreeGitAdded = git.added,
              NeoTreeGitConflict = git.conflict,
              NeoTreeGitDeleted = git.deleted,
              NeoTreeGitModified = git.modified,
              NeoTreeDotFile = { fg = plt.comment },
              -- Oil git colors
              OilGitAdded = git.added,
              OilGitModified = git.modified,
              OilGitRenamed = git.renamed,
              OilGitUntracked = git.untracked,
              OilGitIgnored = git.ignored,
            },
          }
        end)
      end
    end,
  },
}
