-- NOTE: adds support for Obsidian vaults, Markdown links, and more
---@type LazySpec
return {
  "obsidian-nvim/obsidian.nvim",
  event = { "BufReadPre  */obsidian/*.md" },
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "hrsh7th/nvim-cmp", optional = true },
    -- NOTE: allows drag and drop / copy and pasting images
    {
      "hakonharnes/img-clip.nvim",
      event = "VeryLazy",
      opts = {
        default = {
          dir_path = "assets",
          -- Use Obsidian-style links: ![[image.png]] instead of ![](image.png)
          use_absolute_path = false,
          relative_to_current_file = true,
        },
      },
    },
  },
  opts = function(_, opts)
    local astrocore = require "astrocore"
    return astrocore.extend_tbl(opts, {
      legacy_commands = false,
      workspaces = {
        { path = vim.env.HOME .. "/obsidian/notes" },
        { path = vim.env.HOME .. "/obsidian/vault" },
        { path = vim.env.HOME .. "/obsidian/writing" },
      },
      attachments = { folder = "assets" },
      open = {
        use_advanced_uri = true,
      },
      finder = (astrocore.is_available "snacks.pick" and "snacks.pick")
        or (astrocore.is_available "telescope.nvim" and "telescope.nvim")
        or (astrocore.is_available "fzf-lua" and "fzf-lua")
        or (astrocore.is_available "mini.pick" and "mini.pick"),

      templates = {
        subdir = "templates",
        date_format = "%Y-%m-%d-%a",
        time_format = "%H:%M",
      },
      daily_notes = {
        folder = "daily",
      },
      frontmatter = {
        enabled = true,
        func = require("obsidian.builtin").frontmatter,
        sort = { "id", "aliases", "tags" },
      },
    })
  end,
}
