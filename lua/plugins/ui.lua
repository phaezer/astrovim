---@type LazySpec
return {
  -- NOTE: provides highlighting for nested delimiters like parentheses, brackets, and braces in different colors.
  {
    "HiPhish/rainbow-delimiters.nvim",
    lazy = false,
    enabled = true,
    cond = not vim.g.vscode,
    config = function()
      ---@diagnostic disable-next-line: inject-field
      vim.g.rainbow_delimiters = {
        strategy = {
          [""] = "rainbow-delimiters.strategy.global",
          vim = "rainbow-delimiters.strategy.local",
        },
        query = {
          [""] = "rainbow-delimiters",
          -- lua = 'rainbow-blocks',
        },
        priority = {
          [""] = 110,
          lua = 210,
        },
        highlight = require("colors.highlights").rainbow.names.delimiters,
      }
    end,
  },

  -- NOTE: highlights other uses of the word under the cursor
  {
    "RRethy/vim-illuminate",
    config = function()
      require("illuminate").configure {
        delay = 100,
        filetypes_denylist = {
          "noice",
          "dirbuf",
          "dirvish",
          "fugitive",
          "Outline",
          "Oil",
          "neo-tree",
          "snacks_dashboard",
        },
      }
    end,
  },

  -- NOTE: notification manager that can be used to display messages, cmdline, and popupmenu in a more consistent and customizable way.
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    enabled = true,
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    opts = {
      routes = {
        {
          view = "notify",
          filter = { event = "msg_showmode" },
        },
        {
          view = "split",
          filter = { event = "msg_show", min_height = 20 },
        },
      },
      lsp = {
        progress = { enabled = false }, -- progress is shown in
        -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = false,
        },
        hover = {
          enabled = false,
        },
        signature = {
          enabled = false,
        },
      },
      -- you can enable a preset for easier configuration
      presets = {
        bottom_search = true,
        command_palette = true, -- position the cmdline and popupmenu together
        long_message_to_split = true, -- long messages will be sent to a split
        inc_rename = true, -- enables an input dialog for inc-rename.nvim
        lsp_doc_border = false,
      },
      cmdline = {
        enabled = true,
        view = "cmdline_popup",
        -- opts = {}, -- global options for the cmdline. See section on views
        format = {
          cmdline = { pattern = "^:", icon = "", lang = "vim" },
          search_down = { kind = "search", pattern = "^/", icon = " ", lang = "regex" },
          search_up = { kind = "search", pattern = "^%?", icon = " ", lang = "regex" },
          filter = { pattern = "^:%s*!", icon = "󱆃", lang = "bash" },
          lua = {
            pattern = { "^:%s*lua%s+", "^:%s*lua%s*=%s*", "^:%s*=%s*" },
            icon = "",
            lang = "lua",
          },
          help = { pattern = "^:%s*he?l?p?%s+", icon = "" },
          input = { view = "cmdline_input", icon = "󰥻 " }, -- Used by input()
        },
      },
      commands = {
        history = {
          -- options for the message history that you get with `:Noice`
          view = "split",
          opts = { enter = true, format = "details" },
          filter = {
            any = {
              { event = "notify" },
              { error = true },
              { warning = true },
              { event = "msg_show", kind = { "" } },
              { event = "lsp", kind = "message" },
            },
          },
        },
        last = {
          view = "popup",
          opts = { enter = true, format = "details" },
          filter = {
            any = {
              { event = "notify" },
              { error = true },
              { warning = true },
              { event = "msg_show", kind = { "" } },
              { event = "lsp", kind = "message" },
            },
          },
          filter_opts = { count = 1 },
        },
        errors = {
          -- options for the message history that you get with `:Noice`
          view = "popup",
          opts = { enter = true, format = "details" },
          filter = { error = true },
          filter_opts = { reverse = true },
        },
        all = {
          view = "split",
          opts = { enter = true, format = "details" },
          filter = {},
        },
      },
      -- SEE: https://github.com/folke/noice.nvim/blob/main/lua/noice/config/views.lua
      -- for styling elements refer to NUI docs:
      --   popup: https://github.com/MunifTanjim/nui.nvim/tree/main/lua/nui/popup
      --   split: shttps://github.com/MunifTanjim/nui.nvim/tree/main/lua/nui/split
      views = {
        cmdline_popup = {
          relative = "editor",
          position = {
            row = "50%",
            col = "50%",
          },
        },
        popup = {
          relative = "editor",
          position = {
            row = "50%",
            col = "50%",
          },
        },
      },
    },
  },

  -- NOTE: displays lsp progress in bottom right
  {
    "j-hui/fidget.nvim",
    opts = {},
  },

  -- NOTE: hover adds better context for hovering
  {
    "lewis6991/hover.nvim",
    lazy = true,
    specs = {
      {
        "AstroNvim/astrocore",
        opts = {
          options = { opt = { mousemoveevent = true } },
          mappings = {
            n = {
              K = { function() require("hover").open() end, desc = "Hover cursor" },
              gK = { function() require("hover").select() end, desc = "Hover selection" },
              ["]h"] = { function() require("hover").switch "next" end, desc = "Next hover source" },
              ["[h"] = { function() require("hover").switch "previous" end, desc = "Previous hover source" },
            },
          },
        },
      },
      {
        "AstroNvim/astrolsp",
        opts = { mappings = { n = { K = false } } },
      },
    },
    opts = {
      init = function() require "hover.providers.lsp" end,
    },
  },

  -- NOTE: visual whitespace provides a way to visualize whitespace characters in the editor, such as spaces, tabs, and newlines.
  {
    "mcauley-penney/visual-whitespace.nvim",
    lazy = true,
    event = "BufEnter",
    opts = {
      enabled = true,
      highlight = { link = "Visual", default = true },
      match_types = {
        space = true,
        tab = true,
        nbsp = true,
        lead = true,
        trail = true,
      },
      list_chars = {
        eol = "󰌑",
        tab = "  ",
        lead = "",
        trail = "",
        extends = "󰄾",
        precedes = "󰄽",
        space = "",
        nbsp = "",
      },
      fileformat_chars = {
        unix = "󰌑",
        mac = "",
        dos = "󰘌",
      },
      ignore = {
        filetypes = {
          "dashboard",
          "neo-tree",
          "snacks_dashboard",
          "Outline",
          "Oil",
        },
        buftypes = {
          "Terminal",
        },
      },
    },
    keys = {
      {
        "<leader>u.",
        function() require("visual-whitespace").toggle() end,
        desc = "toggle visual whitespace",
      },
    },
  },
  -- NOTE: adds visible marks to the gutter
  {
    "dimtion/guttermarks.nvim",
    event = "VeryLazy",
    init = function()
      vim.keymap.set("n", "dm", function()
        local buf = vim.api.nvim_get_current_buf()
        local line = vim.api.nvim_win_get_cursor(0)[1]
        for _, m in ipairs(vim.fn.getmarklist(buf)) do
          if m.pos[2] == line and m.mark:match "^'[a-z]" then vim.api.nvim_buf_del_mark(buf, m.mark:sub(2)) end
        end
        for _, m in ipairs(vim.fn.getmarklist()) do
          if m.pos[1] == buf and m.pos[2] == line and m.mark:match "^'[A-Z]" then
            vim.api.nvim_del_mark(m.mark:sub(2))
          end
        end
        require("guttermarks").refresh()
      end, { desc = "delete marks on this line" })
    end,
  },

  -- NOTE: better breadcrumbs than heirline
  {
    "Bekaboo/dropbar.nvim",
    event = "UIEnter",
    opts = {
      icons = {
        ui = {
          bar = {
            separator = "  ",
            extends = "󰇘",
          },
          menu = {
            separator = " ",
            indicator = " ",
          },
        },
      },
    },
    specs = {
      {
        "rebelot/heirline.nvim",
        optional = true,
        opts = function(_, opts) opts.winbar = nil end,
      },
      {
        "catppuccin",
        optional = true,
        opts = { integrations = { dropbar = { enabled = true } } },
      },
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<Leader>;"] = {
                function() require("dropbar.api").pick() end,
                desc = "Dropbar pick",
              },
              ["[;"] = {
                function() require("dropbar.api").goto_context_start() end,
                desc = "Go to start of current context",
              },
              ["];"] = {
                function() require("dropbar.api").select_next_context() end,
                desc = "Go to next context",
              },
            },
          },
        },
      },
    },
  },

  -- NOTE: customized heirline config
  {
    "rebelot/heirline.nvim",
    opts = function(_, opts)
      local status = require "astroui.status"
      local uv = vim.uv or vim.loop
      uv.new_timer():start( -- timer for updating the time
        (60 - tonumber(os.date "%S")) * 1000, -- offset timer based on current seconds past the minute
        60000, -- update every 60 seconds
        vim.schedule_wrap(
          function() vim.api.nvim_exec_autocmds("User", { pattern = "UpdateTime", modeline = false }) end
        )
      )
      opts.statusline = {
        -- default highlight for the entire statusline
        hl = { fg = "fg", bg = "bg" },
        -- each element following is a component in astroui.status module

        -- add the vim mode component
        status.component.mode {
          -- enable mode text with padding as well as an icon before it
          mode_text = {
            icon = { kind = "VimIcon", padding = { right = 1, left = 1 } },
          },
          surround = {
            separator = "mode",
            color = function() return { main = status.hl.mode_bg(), right = "blank_bg" } end,
          },
        },
        status.component.builder {
          { provider = "" },
          surround = {
            separator = "left",
            color = { main = "blank_bg", right = "file_info_bg" },
          },
        },
        status.component.file_info {
          filename = { fallback = "Empty" },
          filetype = false,
          file_read_only = false,
          padding = { right = 1 },
          surround = { separator = "left", condition = false },
        },
        -- add a component for the current git branch if it exists and use no separator for the sections
        status.component.git_branch {
          git_branch = { padding = { left = 1 } },
          surround = { separator = "none" },
        },
        -- add a component for the current git diff if it exists and use no separator for the sections
        status.component.git_diff {
          padding = { left = 1 },
          surround = { separator = "none" },
        },
        status.component.fill(),
        status.component.lsp {
          lsp_client_names = false,
          surround = { separator = "none", color = "bg" },
        },
        status.component.fill(),
        status.component.diagnostics { surround = { separator = "right" }, padding = { right = 1 } },
        status.component.lsp {
          lsp_progress = false,
          padding = { right = 1 },
          surround = { separator = "right" },
        },

        {
          flexible = 1,
          {
            -- define a simple component where the provider is just a folder icon
            status.component.builder {
              -- astronvim.get_icon gets the user interface icon for a closed folder with a space after it
              { provider = require("astroui").get_icon "FolderClosed" },
              -- add padding after icon
              padding = { right = 1 },
              -- set the foreground color to be used for the icon
              hl = { fg = "bg" },
              -- use the right separator and define the background color
              surround = { separator = "right", color = "folder_icon_bg" },
            },
            -- add a file information component and only show the current working directory name
            status.component.file_info {
              -- we only want filename to be used and we can change the fname
              -- function to get the current working directory name
              filename = {
                fname = function(nr) return vim.fn.getcwd(nr) end,
                padding = { left = 1, right = 1 },
              },
              -- disable all other elements of the file_info component
              filetype = false,
              file_icon = false,
              file_modified = false,
              file_read_only = false,
              -- use no separator for this part but define a background color
              surround = {
                separator = "none",
                color = "file_info_bg",
                condition = false,
              },
            },
          },
          {},
        },
        { -- make nav section with icon border
          -- define a custom component with just a file icon
          status.component.builder {
            { provider = require("astroui").get_icon "ScrollText" },
            padding = { right = 1 },
            -- set the icon
            hl = { fg = "bg" },
            surround = {
              separator = "right",
              color = { main = "nav_icon_bg", left = "file_info_bg" },
            },
          },
          status.component.nav {
            percentage = { padding = { right = 1 } },
            ruler = false,
            scrollbar = false,
            surround = { separator = "", color = "file_info_bg" },
          },
        },
        -- clock
        status.component.builder {
          {
            provider = function()
              local time = os.date "%H:%M"
              ---@cast time string
              return status.utils.stylize(time, {
                icon = { kind = "Clock", padding = { right = 1 } }, -- add icon
                padding = { right = 1 }, -- pad the right side
              })
            end,
          },
          update = {
            "ModeChanged",
            pattern = "*:*",
            callback = vim.schedule_wrap(function() vim.cmd.redrawstatus() end),
          },
          hl = status.hl.get_attributes "mode", -- highlight based on mode attributes
          surround = {
            separator = "clock",
            color = { main = status.hl.mode_bg(), left = "file_info_bg" },
          }, -- background highlight based on mode
          init = status.init.update_events {
            { "User", pattern = "UpdateTime", callback = vim.schedule_wrap(function() vim.cmd.redrawstatus() end) },
          },
        },
      }
    end,
  },
}
