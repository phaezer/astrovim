-- NOTE: A Neovim plugin for interacting with pi - the minimal cli agent.
---@type LazySpec
return {
  "carderne/pi-nvim",
  commands = { "Pi", "PiSend", "PiSendFile", "PiSendSelection", "PiSendBuffer", "PiPing" },
  opts = {
    {
      socket_path = nil, -- auto-discover
      set_default_keymaps = false,
    },
  },
  specs = {
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        if not opts.mappings then opts.mappings = {} end
        local prefix = "<Leader>ap"
        opts.mappings.n = opts.mappings.n or {}
        opts.mappings.v = opts.mappings.v or {}
        opts.mappings.n[prefix] = { desc = " pi" }
        opts.mappings.v[prefix] = { desc = " pi" }
        opts.mappings.n[prefix .. "p"] = { "<cmd>Pi<cr>", desc = "Open Pi" }
        opts.mappings.n[prefix .. "s"] = { "<cmd>PiSend<cr>", desc = "Send to Pi" }
        opts.mappings.n[prefix .. "f"] = { "<cmd>PiSendFile<cr>", desc = "Send file to Pi" }
        opts.mappings.v[prefix .. "s"] = { "<cmd>PiSendSelection<cr>", desc = "Send selection to Pi" }
        opts.mappings.n[prefix .. "b"] = { "<cmd>PiSendBuffer<cr>", desc = "Send buffer to Pi" }
        opts.mappings.n[prefix .. "i"] = { "<cmd>PiPing<cr>", desc = "Ping Pi" }
      end,
    },
  },
}
