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
    dependencies = {
      "saghen/blink.download",
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<leader>kk"] = {
                function() require("kubectl").toggle { tab = true } end,
                desc = "Toggle kubectl",
              },
            },
          },
        },
      },
    },
    opts = {},
  },

  -- NOTE: provides auto schema detection
  {
    "cenk1cenk2/schema-companion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<leader>ks"] = {
                function() require("schema-companion").select_schema() end,
                desc = "Select schema",
                silent = true,
              },
            },
          },
        },
      },
    },
    opts = {},
  },

  -- NOTE: kustomize helper that includes kubent and kubeconform commands
  {
    "allaman/kustomize.nvim",
    dependencies = {
      "nvim-neo-tree/neo-tree.nvim",
      "L3MON4D3/LuaSnip",
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<leader>kv"] = { "<cmd>KustomizeValidate<cr>", desc = "Run kubeconform" },
              ["<leader>kd"] = { "<cmd>KustomizeDepreciations<cr>", desc = "Run kubent" },
              ["<leader>ku"] = { desc = "Kustomize" },
              ["<leader>kb"] = { "<cmd>KustomizeBuild<cr>", desc = "Kustomize Build" },
              ["<leader>kk"] = { "<cmd>KustomizeListKinds<cr>", desc = "Kustomize List Kinds" },
              ["<leader>kp"] = { "<cmd>KustomizePrintResources<cr>", desc = "Kustomize Print Resources" },
              ["<leader>kl"] = { "<cmd>KustomizeListResources<cr>", desc = "Kustomize List Resources" },
            },
          },
        },
      },
    },
    ft = "yaml",
    opts = {
      enable_key_mappings = false,
      enable_lua_snip = true,
      run = {
        validate = {
          cmd = "kubeconform",
          args = {
            "-strict",
            "-schema-location",
            "default",
            "-schema-location",
            "https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/{{.Group}}/{{.ResourceKind}}_{{.ResourceAPIVersion}}.json",
            "-schema-location",
            "https://json.schemastore.org/kustomization.json", -- for kustomize.config.k8s.io/v1beta1 which is not included above
          },
        },
        deprecations = {
          cmd = "kubent",
          args = { "-t", "1.27", "-c=false", "--helm3=false", "-l=error", "-e", "-f" },
        },
      },
    },
  },
}
