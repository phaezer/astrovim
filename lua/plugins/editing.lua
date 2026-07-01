---@type LazySpec
return {
  -- NOTE: adds additional mappings to CTRL-A, CTRL-X for toggling booleans and more
  {
    "nat-418/boole.nvim",
    lazy = false,
    opts = {
      mappings = {
        increment = "<C-a>",
        decrement = "<C-x>",
      },
    },
  },

  -- NOTE: Highlights todo, notes, etc in comments
  {
    "folke/todo-comments.nvim",
    lazy = false,
    opts = {
      keywords = {
        FIX = {
          icon = "󰨰",
          color = "error",
          alt = { "FIXME", "BUG", "FIXIT", "ISSUE" },
        },
        TODO = { icon = "", color = "info" },
        HACK = { icon = "", color = "warning" },
        WARN = { icon = "", color = "warning", alt = { "WARNING", "XXX" } },
        PERF = { icon = "󱐌", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
        NOTE = { icon = "󰙎", color = "hint", alt = { "INFO", "NB" } },
        TEST = { icon = "󰂓", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
        DOC = {
          icon = "",
          color = "hint",
          alt = { "SRC", "SEE", "DOCUMENTATION", "DOCS", "README", "RTFM" },
        },
      },
      gui_style = {
        bg = "BOLD", -- The gui style to use for the bg highlight group.
      },
      highlight = {
        multiline = true, -- enable multiline todo comments
        multiline_pattern = "^\\s+.", -- lua pattern to match the next multiline from the start of the matched keyword
        multiline_context = 10, --alt extra lines that will be re-evaluated when changing a line
        before = "fg", -- "fg" or "bg" or empty
        keyword = "wide_bg", -- "fg", "bg", "wide", "wide_bg", "wide_fg" or empty. (wide and wide_bg is the same as bg, but will also highlight surrounding characters, wide_fg acts accordingly but with fg)
        after = "fg", -- "fg" or "bg" or empty
        comments_only = true, -- uses treesitter to match keywords in comments only
        max_line_len = 400, -- ignore lines longer than this
        exclude = {}, -- list of file types to exclude highlighting
      },
    },
  },

  {
    "windwp/nvim-autopairs",
    config = function(plugin, opts)
      require "astronvim.plugins.configs.nvim-autopairs"(plugin, opts) -- include the default astronvim config that calls the setup call
      -- add more custom autopairs configuration such as custom rules
      local npairs = require "nvim-autopairs"
      local Rule = require "nvim-autopairs.rule"
      local cond = require "nvim-autopairs.conds"
      npairs.add_rules(
        {
          Rule("$", "$", { "tex", "latex" })
            -- don't add a pair if the next character is %
            :with_pair(cond.not_after_regex "%%")
            -- don't add a pair if  the previous character is xxx
            :with_pair(
              cond.not_before_regex("xxx", 3)
            )
            -- don't move right when repeat character
            :with_move(cond.none())
            -- don't delete if the next character is xx
            :with_del(cond.not_after_regex "xx")
            -- disable adding a newline when you press <cr>
            :with_cr(cond.none()),
        },
        -- disable for .vim files, but it work for another filetypes
        Rule("a", "a", "-vim")
      )
    end,
  },

  {
    "gbprod/yanky.nvim",
    lazy = false,
    dependencies = { "folke/snacks.nvim" },
    opts = {
      ring = {
        history_length = 100,
        storage = "shada",
        storage_path = vim.fn.stdpath "data" .. "/databases/yanky.db", -- Only for sqlite storage
        sync_with_numbered_registers = true,
        cancel_event = "update",
        ignore_registers = { "_" },
        update_register_on_cycle = false,
        permanent_wrapper = nil,
      },
      picker = {
        select = {
          action = nil, -- nil to use default put action
        },
        telescope = {
          use_default_mappings = true, -- if default mappings should be used
          mappings = nil, -- nil to use default mappings or no mappings (see `use_default_mappings`)
        },
      },
      system_clipboard = {
        sync_with_ring = true,
        clipboard_register = nil,
      },
      highlight = {
        on_put = true,
        on_yank = true,
        timer = 500,
      },
      preserve_cursor_position = {
        enabled = true,
      },
      textobj = {
        enabled = false,
      },
    },
    keys = {
      {
        "<leader>y",
        function()
          ---@diagnostic disable-next-line: undefined-global
          Snacks.picker.yanky()
        end,
        mode = { "n", "x" },
        desc = "Open Yank History",
      },
      { "y", "<Plug>(YankyYank)", desc = "Yank (copy)", mode = { "n", "x" } },
      { "p", "<Plug>(YankyPutAfter)", desc = "Paste after", mode = { "n", "x" } },
      { "P", "<Plug>(YankyPutBefore)", desc = "Paste before", mode = { "n", "x" } },
      {
        "gp",
        "<Plug>(YankyGPutAfter)",
        desc = "Paste after and keep cursor position",
        mode = { "n", "x" },
      },
      {
        "gP",
        "<Plug>(YankyGPutBefore)",
        desc = "Paste before and keep cursor position",
        mode = { "n", "x" },
      },
      { "<c-p>", "<Plug>(YankyPreviousEntry)", desc = "Yank" },
      { "<c-n>", "<Plug>(YankyNextEntry)", desc = "Delete" },
      { "]p", "<Plug>(YankyPutIndentAfterLinewise)", desc = "Change" },
      { "[p", "<Plug>(YankyPutIndentBeforeLinewise)", desc = "Paste before indent linewise" },
      { "]P", "<Plug>(YankyPutIndentAfterLinewise)", desc = "Paste after indent linewise" },
      { "[P", "<Plug>(YankyPutIndentBeforeLinewise)", desc = "Paste before indent linewise" },
      {
        "iy",
        function() require("yanky.textobj").last_put() end,
        desc = "Paste last yanked text object",
        mode = { "o", "x" },
      },
    },
  },

  -- NOTE: adds support for editing SOPS encrypted files
  {
    "atmask/sops.nvim",
    ft = { "yaml", "json" },
    opts = {
      auto_decrypt = false,
      auto_encrypt = false,
    },
  },

  -- NOTE: adds multiple cursor capabilities
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    config = function()
      local mc = require "multicursor-nvim"
      mc.setup()

      local set = vim.keymap.set

      -- Add or skip cursor above/below the main cursor.
      set({ "n", "x" }, "<C-up>", function() mc.lineAddCursor(-1) end, { desc = "Add cursor above" })
      set({ "n", "x" }, "<C-down>", function() mc.lineAddCursor(1) end, { desc = "Add cursor below" })
      set({ "n", "x" }, "<Leader><C-up>", function() mc.lineSkipCursor(-1) end, { desc = "Skip cursor above" })
      set({ "n", "x" }, "<Leader><C-down>", function() mc.lineSkipCursor(1) end, { desc = "Skip cursor below" })

      -- Add or skip adding a new cursor by matching word/selection
      set({ "n", "x" }, "<Leader>n", function() mc.matchAddCursor(1) end, { desc = "Add cursor by match" })
      set({ "n", "x" }, "<Leader>s", function() mc.matchSkipCursor(1) end, { desc = "Skip cursor by match" })
      set({ "n", "x" }, "<Leader>N", function() mc.matchAddCursor(-1) end, { desc = "Add cursor by match (reverse)" })
      set({ "n", "x" }, "<Leader>S", function() mc.matchSkipCursor(-1) end, { desc = "Skip cursor by match (reverse)" })

      -- Add and remove cursors with control + left click.
      set("n", "<C-leftmouse>", mc.handleMouse)
      set("n", "<C-leftdrag>", mc.handleMouseDrag)
      set("n", "<C-leftrelease>", mc.handleMouseRelease)

      -- Disable and enable cursors.
      set({ "n", "x" }, "<C-q>", mc.toggleCursor)

      -- Mappings defined in a keymap layer only apply when there are
      -- multiple cursors. This lets you have overlapping mappings.
      mc.addKeymapLayer(function(layerSet)
        -- Select a different cursor as the main one.
        layerSet({ "n", "x" }, "<C-left>", mc.prevCursor)
        layerSet({ "n", "x" }, "<C-right>", mc.nextCursor)

        -- Delete the main cursor.
        layerSet({ "n", "x" }, "<Leader>x", mc.deleteCursor)

        -- Enable and clear cursors using escape.
        layerSet("n", "<esc>", function()
          if not mc.cursorsEnabled() then
            mc.enableCursors()
          else
            mc.clearCursors()
          end
        end)
      end)

      -- Customize how cursors look.
      local hl = vim.api.nvim_set_hl
      hl(0, "MultiCursorCursor", { reverse = true })
      hl(0, "MultiCursorVisual", { link = "Visual" })
      hl(0, "MultiCursorSign", { link = "SignColumn" })
      hl(0, "MultiCursorMatchPreview", { link = "Search" })
      hl(0, "MultiCursorDisabledCursor", { reverse = true })
      hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
      hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
    end,
  },
}
