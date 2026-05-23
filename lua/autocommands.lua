-- do not add empty lines to registry
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    if vim.v.event.operator == "d" and vim.fn.getline "." == "" then vim.fn.setreg('"', "") end
  end,
})
