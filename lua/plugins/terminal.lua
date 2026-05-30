---@type LazySpec
return {
  -- NOTE: opens nvim files in current nvim session from terminal
  {
    "willothy/flatten.nvim",
    opts = {
      block_for = {
        gitcommit = true,
        gitrebase = true,
      },
      disable_cmd_passthrough = false,
      nest_if_no_args = false,
      nest_if_cmds = false,
      window = {
        open = "current",
        diff = "tab_vsplit",
        focus = "first",
      },
      integrations = {
        kitty = false,
        wezterm = false,
      },
    },
    lazy = false,
    priority = 1001,
  },

  -- NOTE: allows going to specific lines in files from terminal output
  { "wsdjeg/vim-fetch" },
}
