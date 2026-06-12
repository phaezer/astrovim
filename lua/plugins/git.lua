---@type LazySpec
return {
  {
    "NeogitOrg/neogit",
    opts = {
      kind = "split", -- opens neogit in a split
      signs = {
        section = { "", "" },
        item = { "", "" },
        hunk = { "", "" },
      },
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    opts = {
      preview_config = {
        -- Options passed to nvim_open_win
        border = "single",
        style = "minimal",
        relative = "cursor",
        row = 0,
        col = 1,
      },
      on_attach = function(bufnr)
        local gs = require "gitsigns"
        local wk = require "which-key"
        local prefix = "<Leader>g"
        wk.add {
          {
            "]c",
            function()
              if vim.wo.diff then
                vim.cmd.normal { "]c", bang = true }
              else
                gs.nav_hunk "next"
              end
            end,
            buffer = bufnr,
            desc = "Jump to next git change",
          },
          {
            "[c",
            function()
              if vim.wo.diff then
                vim.cmd.normal { "[c", bang = true }
              else
                gs.nav_hunk "prev"
              end
            end,
            buffer = bufnr,
            desc = "Jump to previous git change",
          },
          { prefix .. "q", gs.setqflist, desc = "Git Hunks to qflist", buffer = bufnr },
          { prefix .. "B", gs.blame_line, desc = "Git blame line", buffer = bufnr },
          {
            prefix .. "Q",
            function() gs.setqflist "all" end,
            buffer = bufnr,
            desc = "All Git Hunks to qflist",
          },
        }
      end,
    },
  },
}
