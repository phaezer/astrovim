vim.cmd("colorscheme " .. (vim.env.NVIM_THEME or "catppuccin-macchiato"))

-- toggleterm mappings
function _G.set_terminal_keymaps()
  local opts = { noremap = true }
  vim.api.nvim_buf_set_keymap(0, "t", "<esc><esc>", [[<C-\><C-n>]], opts)
end

vim.cmd "autocmd! TermOpen term://* lua set_terminal_keymaps()"

-- enable mise
require("vim.treesitter.query").add_predicate("is-mise?", function(_, _, bufnr, _)
  local filepath = vim.api.nvim_buf_get_name(tonumber(bufnr) or 0)
  local filename = vim.fn.fnamemodify(filepath, ":t")
  return string.match(filename, ".*mise.*%.toml$") ~= nil
end, { force = true, all = false })

-- globally disable code lens in favor of lensline
vim.lsp.codelens.enable(false)

-- allow hidden buffers
vim.opt.hidden = true

-- do not add empty lines to registry
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    if vim.v.event.operator == "d" and vim.fn.getline "." == "" then vim.fn.setreg('"', "") end
  end,
})
