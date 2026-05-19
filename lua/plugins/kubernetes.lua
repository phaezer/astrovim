---@type LazySpec
return {
  {
    "ramilito/kubectl.nvim",
    -- use a release tag to download pre-built binaries
    version = "2.*",
    -- OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
    -- build = 'make build',
    -- OR if you use nix, build from source with:
    -- build = 'nix run .#build-plugin',
    dependencies = "saghen/blink.download",
    config = function()
      ---@diagnostic disable-next-line: missing-parameter
      require("kubectl").setup()
      vim.keymap.set(
        "n",
        "<leader>kk",
        '<cmd>lua require("kubectl").toggle({ tab: boolean })<cr>',
        { noremap = true, silent = true, desc = "toggle kubectl" }
      )
    end,
  },

  -- NOTE: provides auto schema detection
  {
    "cenk1cenk2/schema-companion.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    init = function()
      vim.keymap.set(
        "n",
        "<leader>ks",
        '<cmd>lua require("schema-companion").select_schema()<cr>',
        { noremap = true, silent = true, desc = "select schema" }
      )
    end,
  },
}
