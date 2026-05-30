---@type LazySpec
return {
  -- NOTE: adds support for obsidian vaults, markdown links, and more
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
    dependencies = {
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = { ["<leader>Z"] = { "<cmd>ZenMode<cr>", desc = "Zen Mode" } },
          },
        },
      },
    },
    cmd = { "ZenMode" },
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

  -- NOTE: used for setting hard or soft wraps
  -- SEE: https://github.com/preservim/vim-pencil
  {
    "preservim/vim-pencil",
    dependencies = {
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = { ["<leader>jp"] = { "<cmd>TogglePencil<cr>", desc = "Toggle Pencil" } },
          },
        },
      },
    },
    cmd = { "Pencil", "PencilOff", "TogglePencil", "PencilToggle", "NoPencil" },
    init = function()
      -- set the hard / soft wrap length
      vim.g["pencil#textwidth"] = 80
    end,
  },

  -- NOTE: used for curly quotes and other typographical niceties
  {
    "preservim/vim-textobj-quote",
    dependencies = {
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = { ["<leader>je"] = { "<cmd>ToggleEducate<cr>", desc = "Toggle Educate" } },
          },
        },
      },
    },
    cmd = { "Educate", "ToggleEducate", "NoEducate" },
    ft = { "markdown", "text", "tex" },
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

  -- NOTE: support for ascii diagram drawing
  {
    "jbyuki/venn.nvim",
    ft = { "markdown", "text", "tex" },
    specs = {
      {
        "AstroNvim/astrocore",
        opts = function(_, opts)
          -- SEE: https://github.com/jbyuki/venn.nvim#using-toggle-command
          local function toggle_venn()
            local venn_enabled = vim.inspect(vim.b.venn_enabled)
            if venn_enabled == "nil" then
              vim.b.venn_enabled = true
              vim.cmd [[setlocal ve=all]]
              -- draw a line on HJKL keystokes
              vim.api.nvim_buf_set_keymap(0, "n", "J", "<C-v>j:VBox<CR>", { noremap = true })
              vim.api.nvim_buf_set_keymap(0, "n", "K", "<C-v>k:VBox<CR>", { noremap = true })
              vim.api.nvim_buf_set_keymap(0, "n", "L", "<C-v>l:VBox<CR>", { noremap = true })
              vim.api.nvim_buf_set_keymap(0, "n", "H", "<C-v>h:VBox<CR>", { noremap = true })
              -- draw a box by pressing "f" with visual selection
              vim.api.nvim_buf_set_keymap(0, "v", "f", ":VBox<CR>", { noremap = true })
            else
              vim.cmd [[setlocal ve=]]
              vim.api.nvim_buf_del_keymap(0, "n", "J")
              vim.api.nvim_buf_del_keymap(0, "n", "K")
              vim.api.nvim_buf_del_keymap(0, "n", "L")
              vim.api.nvim_buf_del_keymap(0, "n", "H")
              vim.api.nvim_buf_del_keymap(0, "v", "f")
              vim.b.venn_enabled = nil
            end
          end

          if not opts.mappings then opts.mappings = {} end
          local prefix = "<Leader>j"
          opts.mappings.n[prefix .. "v"] = { toggle_venn(), desc = "Toggle Venn" }
        end,
      },
    },
  },
}
