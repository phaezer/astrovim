---@type LazySpec
return {
  {
    "obsidian-nvim/obsidian.nvim",
    event = { "BufReadPre  */obsidian/*.md" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "hrsh7th/nvim-cmp", optional = true },
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["gf"] = {
                function()
                  if require("obsidian").util.cursor_on_markdown_link() then
                    return "<Cmd>Obsidian follow_link<CR>"
                  else
                    return "gf"
                  end
                end,
                desc = "Obsidian Follow Link",
              },
            },
          },
        },
      },
    },
    opts = function(_, opts)
      local astrocore = require "astrocore"
      return astrocore.extend_tbl(opts, {
        legacy_commands = false,
        workspaces = {
          {
            path = vim.env.HOME .. "/obsidian/notes",
          },
          {
            path = vim.env.HOME .. "/obsidian/writing",
          },
        },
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
        completion = {
          nvim_cmp = astrocore.is_available "nvim-cmp",
          blink = astrocore.is_available "blink",
        },
        frontmatter = {
          enabled = true,
          func = require("obsidian.builtin").frontmatter,
          sort = { "id", "aliases", "tags" },
        },
      })
    end,
  },

  -- TODO: set keymaps for writing tools?
  -- NOTE: zen mode for distraction free writing
  {
    "folke/zen-mode.nvim",
    opts = {
      plugins = {
        twilight = { enabled = false },
      },
    },
    keys = {
      { "<C-Z>", "<Cmd>ZenMode<CR>", desc = "Enter Zen Mode" },
    },
  },

  -- NOTE: definitions and synonyms using datamuse provider
  {
    "Praczet/words-the-def.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },

  -- NOTE: used for setting hard or soft wraps
  -- SEE: https://github.com/preservim/vim-pencil
  {
    "preservim/vim-pencil",
    cmd = { "Pencil", "PencilOff", "TogglePencil", "PencilToggle", "NoPencil" },
    ft = { "markdown", "text", "tex" },
  },

  -- NOTE: used for curly quotes and other typographical niceties
  -- SEE: https://github.com/preservim/vim-textobj-quote
  {
    "preservim/vim-textobj-quote",
    ft = { "markdown", "text", "tex" },
  },

  -- NOTE: wrapper for vale.io
  {
    "marcelofern/vale.nvim",
    -- path to your vale-specific configuration.
    opts = {
      vale_config_path = "$HOME/.config/vale/vale.ini",
    },
  },
}
