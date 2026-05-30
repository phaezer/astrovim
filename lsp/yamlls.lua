-- SEE: https://github.com/cenk1cenk2/schema-companion.nvim
return require("schema-companion").setup_client(
  require("schema-companion").adapters.yamlls.setup {
    sources = {
      require("schema-companion").sources.matchers.kubernetes.setup { version = "master" },
      require("schema-companion").sources.lsp.setup(),
      require("schema-companion").sources.schemas.setup {
        {
          name = "Kubernetes master",
          uri = "https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/master-standalone-strict/all.json",
        },
        {
          name = "Kubernetes v1.29",
          uri = "https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/v1.29.7-standalone-strict/all.json",
        },
        {
          name = "Kubernetes v1.30",
          uri = "https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/v1.30.3-standalone-strict/all.json",
        },
        {
          name = "Fluxcd 2",
          uri = "https://raw.githubusercontent.com/fluxcd-community/flux2-schemas/refs/heads/main/all.json",
        },
        {
          name = "Any",
          uri = "https://www.schemastore.org/any.json",
        },
      },
    },
  },
  {
    settings = { yaml = { schemaStore = { enable = false, url = "" } } },
  }
)
