---@type LazySpec
return {
  {
    "hrsh7th/cmp-calc",
    lazy = true,
    specs = {
      {
        "saghen/blink.cmp",
        dependencies = "hrsh7th/cmp-calc",
        specs = { "Saghen/blink.compat", version = "*", lazy = true, opts = {} },
        opts = {
          sources = {
            default = { "calc" },
            providers = {
              calc = { name = "calc", module = "blink.compat.source", score_offset = -1 },
            },
          },
        },
      },
    },
  },

  -- NOTE: provides directory completion
  {
    "mikavilpas/blink-ripgrep.nvim",
    lazy = true,
    specs = {
      "saghen/blink.cmp",
      dependencies = "hmikavilpas/blink-ripgrep.nvim",
      opts = {
        sources = {
          default = { "ripgrep" },
          providers = {
            ripgrep = {
              module = "blink-ripgrep",
              name = "Ripgrep",
              min_keyword_length = 3,
              max_items = 3,
              opts = { project_root_marker = { ".git", "package.json", ".root", "go.mod" } },
            },
          },
        },
      },
    },
  },

  -- NOTE: provides dictionary completion source for general word completion
  {
    "Kaiser-Yang/blink-cmp-dictionary",
    dependencies = { "nvim-lua/plenary.nvim" },
    lazy = true,
    specs = {
      "saghen/blink.cmp",
      dependencies = "Kaiser-Yang/blink-cmp-dictionary",
      opts = {
        sources = {
          default = { "dictionary" },
          providers = {
            dictionary = {
              module = "blink-cmp-dictionary",
              name = "dictionary",
              min_keyword_length = 3,
              max_items = 5,
              opts = {
                dictionary_directories = {
                  vim.fn.stdpath "config" .. "/words",
                },
              },
            },
          },
        },
      },
    },
  },
}
