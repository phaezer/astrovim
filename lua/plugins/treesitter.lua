---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      treesitter = {
        highlight = true, -- enable/disable treesitter based highlighting
        indent = true, -- enable/disable treesitter based indentation
        auto_install = true, -- enable/disable automatic installation of detected languages
        ensure_installed = {
          "lua",
          "vim",
          -- add more arguments for adding more treesitter parsers
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    opts = {
      -- if in neovide use multiwindow for blur effect
      multiwindow = vim.g.neovide,
      line_numbers = true,
    },
  },
}
