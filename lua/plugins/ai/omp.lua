---@type LazySpec
return {
  "rauls-kjarners/omp.nvim",
  event = "VeryLazy",
  config = function() require("omp").setup() end,
  dependencies = {
    { "akinsho/toggleterm.nvim" },
  },
  specs = {
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        if not opts.mappings then opts.mappings = {} end
        local prefix = "<Leader>ao"
        -- toggle terminal in horiziontal split with omp
        local Terminal = require("toggleterm.terminal").Terminal
        local omp = Terminal:new {
          cmd = "omp",
          direction = "vertical",
          display_name = "oh my pi",
          id = 314,
        }
        opts.mappings.n[prefix] = { desc = "Oh My Pi" }
        opts.mappings.n[prefix .. "t"] = {
          function() omp:toggle() end,
          desc = "Toggle OMP",
        }
        -- TODO: add mappings to send lines / page references to OMP
      end,
    },
  },
}
