---@type LazySpec
return {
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
      local hl = require "colors.highlights"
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
            fg_alpha = 0.7,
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
}
