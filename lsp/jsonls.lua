-- SEE: https://github.com/cenk1cenk2/schema-companion.nvim
return require("schema-companion").setup_client(
  require("schema-companion").adapters.jsonls.setup {
    sources = {
      require("schema-companion").sources.lsp.setup(),
      require("schema-companion").sources.none.setup(),
    },
  },
  ---@diagnostic disable-next-line: missing-fields
  {
    settings = { json = { validate = { enable = true } } },
  }
)
