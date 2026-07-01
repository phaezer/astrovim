---@type LazySpec
return {
  -- NOTE: A Neovim plugin for interacting with pi - the minimal cli agent.
  -- TODO: setup pi
  {
    "pablopunk/pi.nvim",
    opts = {},
  },

  -- NOTE: sidekick mostly using for NES
  {
    "folke/sidekick.nvim",
    specs = {
      {
        "AstroNvim/astrocore",
        ---@param opts AstroCoreOpts
        opts = function(_, opts)
          local maps = assert(opts.mappings)
          local prefix = "<Leader>A"

          -- Normal mode mappings
          maps.n[prefix] = { desc = require("astroui").get_icon("Sidekick", 1, true) .. "Sidekick" }
          maps.n[prefix .. "a"] = {
            function() require("sidekick.cli").toggle() end,
            desc = "Sidekick Toggle CLI",
          }
          maps.n[prefix .. "s"] = {
            function() require("sidekick.cli").select() end,
            desc = "Select CLI",
          }
          maps.n[prefix .. "d"] = {
            function() require("sidekick.cli").close() end,
            desc = "Detach a CLI Session",
          }
          maps.n[prefix .. "t"] = {
            function() require("sidekick.cli").send { msg = "{this}" } end,
            desc = "Send This",
          }
          maps.n[prefix .. "f"] = {
            function() require("sidekick.cli").send { msg = "{file}" } end,
            desc = "Send File",
          }
          maps.n[prefix .. "p"] = {
            function() require("sidekick.cli").prompt() end,
            desc = "Select Prompt",
          }

          maps.n[prefix .. "n"] = { desc = require("astroui").get_icon("SidekickBrain", 1, true) .. "NES" }
          maps.n[prefix .. "nt"] = {
            function() require("sidekick.nes").toggle() end,
            desc = "Toggle NES",
          }
          maps.n[prefix .. "ne"] = {
            function() require("sidekick.nes").enable() end,
            desc = "Enable NES",
          }
          maps.n[prefix .. "nd"] = {
            function() require("sidekick.nes").disable() end,
            desc = "Disable NES",
          }
          maps.n[prefix .. "nu"] = {
            function() require("sidekick.nes").update() end,
            desc = "Update Suggestions",
          }

          maps.n["<C-y>"] = {
            function()
              if not require("sidekick").nes_jump_or_apply() then return "<C-y>" end
            end,
            expr = true,
            desc = "Goto/Apply Next Edit Suggestion",
          }
          maps.n["<C-.>"] = {
            function() require("sidekick.cli").toggle {} end,
            desc = "Sidekick Toggle",
          }

          -- Visual mode mappings
          maps.x[prefix] = { desc = require("astroui").get_icon("Sidekick", 1, true) .. "Sidekick" }
          maps.x[prefix .. "t"] = {
            function() require("sidekick.cli").send { msg = "{this}" } end,
            desc = "Send This",
          }
          maps.x[prefix .. "v"] = {
            function() require("sidekick.cli").send { msg = "{selection}" } end,
            desc = "Send Visual Selection",
          }
          maps.x[prefix .. "p"] = {
            function() require("sidekick.cli").prompt {} end,
            desc = "Select Prompt",
          }
          maps.x["<C-.>"] = {
            function() require("sidekick.cli").toggle {} end,
            desc = "Sidekick Toggle",
          }

          -- Insert mode mappings
          maps.i["<C-.>"] = {
            function() require("sidekick.cli").toggle {} end,
            desc = "Sidekick Toggle",
          }

          -- Terminal mode mappings
          maps.t["<C-.>"] = {
            function() require("sidekick.cli").toggle {} end,
            desc = "Sidekick Toggle",
          }
        end,
      },
      { "AstroNvim/astroui", opts = { icons = { Sidekick = "", SidekickBrain = "󰧑" } } },
    },
    opts = {
      nes = {
        enabled = true,
      },
      cli = {
        mux = {
          enabled = false,
        },
      },
    },
  },

  -- NOTE: code companion used for CLI / ACP and inline AI gen
  {
    "olimorris/codecompanion.nvim",
    event = "User AstroFile",
    cmd = {
      "CodeCompanion",
      "CodeCompanionActions",
      "CodeCompanionChat",
      "CodeCompanionCmd",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "OXY2DEV/markview.nvim",
      "ravitemer/mcphub.nvim",
    },
    -- force markview to attach to codecompanion buffers
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "codecompanion",
        callback = function() vim.cmd [[Markview attach]] end,
      })
    end,
    opts = {
      interactions = {
        inline = {
          adapter = {
            name = "codestral",
            model = "codestral-latest",
          },
        },
        chat = {
          adapter = "anthropic",
        },
        cmd = {
          adapter = "codestral",
          model = "codestral-latest",
        },
        cli = {
          agent = "claude_code",
          agents = {
            claude_code = {
              cmd = "claude",
              args = {},
              description = "Claude Code CLI",
              provider = "terminal",
            },
          },
        },
      },
      adapters = {
        -- TODO: test adapters
        acp = {
          claude_code = function()
            return require("codecompanion.adapters").extend("claude_code", {
              defaults = {
                mcpServers = "inherit_from_config",
              },
            })
          end,
          gemini_cli = function()
            return require("codecompanion.adapters").extend("gemini_cli", {
              commands = {
                default = {
                  "--experimental-acp",
                },
              },
              defaults = {
                auth_method = "gemini-api-key",
                timeout = 20000, -- 20 seconds
              },
              env = {
                GEMINI_API_KEY = "GEMINI_API_KEY",
              },
            })
          end,
        },
        http = {
          codestral = function()
            return require("codecompanion.adapters").extend("mistral", {
              env = {
                api_key = "CODESTRAL_API_KEY",
              },
              schema = {
                model = {
                  default = "codestral-latest",
                },
              },
            })
          end,
        },
      },
      extensions = {
        mcphub = {
          callback = "mcphub.extensions.codecompanion",
          opts = {
            make_vars = true,
            make_slash_commands = true,
            show_result_in_chat = true,
          },
        },
      },
    },
    specs = {
      {
        "rebelot/heirline.nvim",
        optional = true,

        opts = function(_, opts)
          opts.statusline = opts.statusline or {}
          local spinner_symbols = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
          local astroui = require "astroui.status.hl"
          table.insert(opts.statusline, {
            static = {
              n_requests = 0,
              spinner_index = 0,
              spinner_symbols = spinner_symbols,
              done_symbol = "✓",
            },
            init = function(self)
              if self._cc_autocmds then return end
              self._cc_autocmds = true
              vim.api.nvim_create_autocmd("User", {
                pattern = "CodeCompanionRequestStarted",
                callback = function()
                  self.n_requests = self.n_requests + 1
                  vim.cmd "redrawstatus"
                end,
              })
              vim.api.nvim_create_autocmd("User", {
                pattern = "CodeCompanionRequestFinished",
                callback = function()
                  self.n_requests = math.max(0, self.n_requests - 1)
                  vim.cmd "redrawstatus"
                end,
              })
            end,
            provider = function(self)
              if not package.loaded["codecompanion"] then return nil end
              local symbol
              if self.n_requests > 0 then
                self.spinner_index = (self.spinner_index % #self.spinner_symbols) + 1
                symbol = self.spinner_symbols[self.spinner_index]
              else
                symbol = self.done_symbol
                self.spinner_index = 0
              end
              return ("%d %s"):format(self.n_requests, symbol)
            end,
            hl = function() return astroui.filetype_color() end,
          })
        end,
      },
      { "AstroNvim/astroui", opts = { icons = { CodeCompanion = "󱙺" } } },
      {
        "AstroNvim/astrocore",
        opts = function(_, opts)
          if not opts.mappings then opts.mappings = {} end
          local prefix = "<Leader>a"
          opts.mappings.n = opts.mappings.n or {}
          opts.mappings.v = opts.mappings.v or {}
          opts.mappings.n[prefix] = { desc = require("astroui").get_icon("CodeCompanion", 1, true) .. "CodeCompanion" }
          opts.mappings.v[prefix] = { desc = require("astroui").get_icon("CodeCompanion", 1, true) .. "CodeCompanion" }
          opts.mappings.n[prefix .. "c"] = { "<cmd>CodeCompanionChat Toggle<cr>", desc = "Toggle chat" }
          opts.mappings.v[prefix .. "c"] = { "<cmd>CodeCompanionChat Toggle<cr>", desc = "Toggle chat" }
          opts.mappings.n[prefix .. "l"] = { "<cmd>CodeCompanionCLI<cr>", desc = "Toggle CLI chat" }
          opts.mappings.v[prefix .. "s"] = {
            function() return require("codecompanion").cli("#{this}", { focus = true }) end,
            desc = "Add selection to CLI",
          }
          opts.mappings.v[prefix .. "b"] = {
            function() return require("codecompanion").cli("#{buffer}", { focus = true }) end,
            desc = "Add buffer to CLI",
          }
          opts.mappings.n[prefix .. "p"] = { "<cmd>CodeCompanionActions<cr>", desc = "Open action palette" }
          opts.mappings.v[prefix .. "p"] = { "<cmd>CodeCompanionActions<cr>", desc = "Open action palette" }
          opts.mappings.v[prefix .. "q"] = { "<cmd>CodeCompanion<cr>", desc = "Open inline assistant" }
          opts.mappings.n[prefix .. "q"] = { "<cmd>CodeCompanion<cr>", desc = "Open inline assistant" }
          opts.mappings.v[prefix .. "?"] = { "<cmd>CodeCompanion /explain<cr>", desc = "Explain selection" }
          opts.mappings.v[prefix .. "f"] = { "<cmd>CodeCompanion /fix<cr>", desc = "Fix selection" }
          opts.mappings.v[prefix .. "l"] =
            { "<cmd>CodeCompanion /lsp<cr>", desc = "Explain LSP diagnostics for the selection" }
          opts.mappings.v[prefix .. "a"] = { "<cmd>CodeCompanionChat Add<cr>", desc = "Add selection to chat" }
          opts.mappings.n[prefix .. "gc"] =
            { "<cmd>CodeCompanion #{buffer} write git commit<cr>", desc = "Write git commit from buffer contents" }
        end,
      },
      {
        "OXY2DEV/markview.nvim",
        opts = function(_, opts)
          if not opts.preview then opts.preview = {} end
          if not opts.preview.filetypes then opts.preview.filetypes = { "markdown", "quarto", "rmd" } end
          opts.preview.filetypes = require("astrocore").list_insert_unique(opts.preview.filetypes, { "codecompanion" })
        end,
      },
    },
  },
}
