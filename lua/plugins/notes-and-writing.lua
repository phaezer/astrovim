---@type LazySpec
return {
  -- NOTE: adds support for Obsidian vaults, Markdown links, and more
  {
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

  -- NOTE: zen mode for distraction free writing
  {
    "folke/zen-mode.nvim",
    lazy = false,
    dependencies = {
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<Leader>Z"] = { "<cmd>ZenMode<cr>", desc = "Zen Mode" },
              ["<C-z>"] = { "<cmd>ZenMode<cr>", desc = "Zen Mode" },
            },
          },
        },
      },
    },
    opts = {
      plugins = {
        twilight = { enabled = false },
      },
    },
  },

  -- NOTE: definitions and synonyms using datamuse provider
  {
    "Praczet/words-the-def.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },

  -- NOTE: used for curly quotes and other typographical niceties
  {
    "preservim/vim-textobj-quote",
    lazy = false,
    dependencies = {
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<leader>je"] = { "<cmd>Educate<cr>", desc = "Enable Educate" },
              ["<leader>jE"] = { "<cmd>NoEducate<cr>", desc = "Disable Educate" },
            },
          },
        },
      },
    },
  },

  -- NOTE: wrapper for vale.io
  {
    "marcelofern/vale.nvim",
    dependencies = {
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = { ["<leader>jv"] = { "<cmd>Vale<cr>", desc = "Run Vale" } },
          },
        },
      },
    },
    cmd = { "Vale" },
    opts = {
      vale_config_path = "$HOME/.config/vale/vale.ini",
    },
  },

  -- NOTE: adds wraps at a specific column
  {
    "rickhowe/wrapwidth",
    dependencies = {
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<leader>jw"] = {
                function()
                  vim.g.wrapwidth_enabled = not vim.g.wrapwidth_enabled
                  if vim.g.wrapwidth_enabled then
                    vim.cmd "Wrapwidth 75"
                    vim.opt.wrap = true
                    vim.notify("Writing specificoftwraps enabled", vim.log.levels.INFO)
                  else
                    vim.cmd "Wrapwidth -1"
                    vim.opt.wrap = false
                    vim.notify("Writing specificoftwraps disabled", vim.log.levels.INFO)
                  end
                end,
                desc = "Toggle soft wraps for writing",
              },
            },
          },
        },
      },
    },
  },

  -- NOTE: markdown previewer
  -- this extends the plugin as installed from astrocommunity
  {
    "OXY2DEV/markview.nvim",
    dependencies = {
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<leader>jm"] = { "<cmd>Markview toggle<cr>", desc = "Toggle Markview" },
              ["<leader>jM"] = { "<cmd>Markview splitToggle<cr>", desc = "Toggle Markview split" },
            },
          },
        },
      },
    },
    opts = {
      -- NOTE: disables previews when attaching to buffers, I'd rather manually activate
      preview = {
        enable = false,
        enable_hybrid_mode = false,
      },
      markdown = {
        list_items = {
          shift_width = 2,
          marker_minus = {
            text = "",
          },
          marker_plus = {
            text = "",
          },
          marker_star = {
            text = "󰓎",
          },
        },
      },
    },
  },

  --- NOTE: provides a diagraph picker

  {
    "srackham/digraph-picker.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    lazy = false,
    version = "*",
    config = function()
      local picker = require "digraph-picker"
      picker.setup()
      vim.keymap.set(
        { "i", "n" },
        "<C-k><C-k>",
        picker.insert_digraph,
        { noremap = true, silent = true, desc = "Digraph picker" }
      )
    end,
    specs = {
      "astrocommunity/astrocore",
      opts = {
        mappings = {
          n = {
            ["<Leader>fd"] = {
              function()
                local picker = require "digraph-picker"
                picker.insert_digraph()
              end,
              desc = "Find Digraph",
            },
          },
        },
      },
    },
  },
}
