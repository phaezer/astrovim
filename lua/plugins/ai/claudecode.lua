local prefix = "<leader>al"

---@type LazySpec
return {
  "coder/claudecode.nvim",
  dependencies = {
    "folke/snacks.nvim",
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        local maps = opts.mappings
        maps.n[prefix] = { desc = "Claude Code" }
      end,
    },
  },
  config = true,
  -- `cmd` lets lazy.nvim create command stubs that load the plugin on first use,
  -- so `:ClaudeCode` and friends work on a fresh start. Without it, a keys-only
  -- spec defers loading until a <leader>a* mapping is pressed and the commands
  -- would not exist yet.
  cmd = {
    "ClaudeCode",
    "ClaudeCodeFocus",
    "ClaudeCodeSelectModel",
    "ClaudeCodeAdd",
    "ClaudeCodeSend",
    "ClaudeCodeTreeAdd",
    "ClaudeCodeStatus",
    "ClaudeCodeStart",
    "ClaudeCodeStop",
    "ClaudeCodeOpen",
    "ClaudeCodeClose",
    "ClaudeCodeDiffAccept",
    "ClaudeCodeDiffDeny",
    "ClaudeCodeCloseAllDiffs",
  },
  keys = {
    { prefix, nil, desc = "Claude Code" },
    { prefix .. "c", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { prefix .. "f", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { prefix .. "r", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
    { prefix .. "C", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
    { prefix .. "m", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
    { prefix .. "b", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
    { prefix .. "s", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
    {
      prefix .. "s",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      desc = "Add file",
      ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw", "snacks_picker_list" },
    },
    -- Diff management
    { prefix .. "a", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
    { prefix .. "d", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
  },
}
