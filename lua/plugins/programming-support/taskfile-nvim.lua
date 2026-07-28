-- NOTE: adds Taskfile command running support
---@type LazySpec
return {
  "dasvh/taskfile.nvim",
  config = function() require("taskfile").setup() end,
}
