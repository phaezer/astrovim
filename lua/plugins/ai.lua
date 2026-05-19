---@type LazySpec
return {
  -- NOTE: A Neovim plugin for interacting with pi - the minimal cli agent.
  {
    "pablopunk/pi.nvim",
    opts = {},
  },

  {
    "folke/sidekick.nvim",
    opts = {
      -- add any options here
      cli = {
        mux = {
          enabled = false,
        },
      },
    },
  },
}
