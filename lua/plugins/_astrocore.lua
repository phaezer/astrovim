-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = false, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = false, -- disabled in favor of tiny-inline-diagnostic.nvim
      underline = true,
      -- virtual_lines = true,
    },
    -- passed to `vim.filetype.add`
    filetypes = {},
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = false, -- sets vim.opt.spell
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = false, -- sets vim.opt.wrap
        guicursor = {
          "n-c-sm:block-nCursor",
          "i-ci-ve:ver25-iCursor",
          "v-r-cr-o:hor20-Cursor",
          "t:ver25-blinkon500-blinkoff500-TermCursor",
        },
        breakindent = true,
        ignorecase = true,
        smartcase = true,
        smartindent = true,
        updatetime = 250,
        timeoutlen = 300,
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- navigate buffer tabs
        ["]b"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["[b"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
        -- mappings seen under group name "Buffer"
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },
        ["<Leader>z"] = { desc = "colors" },

        -- move lines
        ["<A-j>"] = { "<cmd> m+ <cr>", desc = "move current line down" },
        ["<A-k>"] = { "<cmd> m-- <cr>", desc = "move current line up" },

        -- write buffer
        ["<A-w>"] = { "<cmd>write<cr>", desc = "write buffer" },

        -- macro remap
        ["q"] = { "<nop>" },
        ["Q"] = { "q", desc = "record macro" },
        ["<C-Q>"] = { "Q", desc = "replay macro" },

        -- exapand / shrink windows
        ["<A-Left>"] = {
          function() require("smart-splits").resize_left() end,
          desc = "Resize window left",
        },

        ["<A-Right>"] = {
          function() require("smart-splits").resize_right() end,
          desc = "Resize window right",
        },
        ["<A-Up>"] = {
          function() require("smart-splits").resize_up() end,
          desc = "Resize window up",
        },
        ["<A-Down>"] = {
          function() require("smart-splits").resize_down() end,
          desc = "Resize window down",
        },

        -- clear highlights
        ["<esc><esc>"] = { "<cmd>noh<cr>", desc = "Clear highlights" },

        -- cursor lines / columns
        ["<Leader>u-"] = {
          function()
            ---@diagnostic disable-next-line: undefined-field
            if vim.opt.cursorline._value == true then
              vim.opt.cursorline = false
            else
              vim.opt.cursorline = true
            end
          end,
          desc = "Toggle cursorline",
        },
        ["<Leader>u:"] = {
          function()
            ---@diagnostic disable-next-line: undefined-field
            if vim.opt.cursorcolumn._value == true then
              vim.opt.cursorcolumn = false
            else
              vim.opt.cursorcolumn = true
            end
          end,
          desc = "Toggle cursorcolumn",
        },
        -- showbreak toggle
        ["<Leader>uB"] = {
          function()
            if vim.opt.showbreak._value == "" then
              vim.opt.showbreak = "↪ "
              vim.notify("Showbreak enabled", vim.log.levels.INFO)
            else
              vim.opt.showbreak = ""
              vim.notify("Showbreak disabled", vim.log.levels.INFO)
            end
          end,
          desc = "Toggle showbreak",
        },
        -- lensline
        ["<Leader>ue"] = { desc = "Lensline" },
        -- Yazi
        ["<Leader>Y"] = { desc = "Yazi" },
        -- writing tools
        ["<Leader>j"] = { desc = "Writing Tools" },
        -- platform ops (kubernetes, docker, etc)
        ["<Leader>k"] = { desc = "Platform Tools" },
      },

      v = {
        -- indent but keep selection
        ["<"] = { "<gv", desc = "indent left" },
        [">"] = { ">gv", desc = "indent right" },

        -- move lines
      },
      i = {
        --use h,j,k,l to nav in insert mode
        ["<A-h>"] = { "<Left>" },
        ["<A-j>"] = { "<Right>" },
        ["<A-k>"] = { "<Up>" },
        ["<A-l>"] = { "<Left>" },
      },
      t = {
        ["<esc><esc>"] = { "<C-\\><C-n>", desc = "Exit terminal mode" },
      },
    },
  },
}
