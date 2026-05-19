local util = require "schemas.util"

local M = {}

M.gh_urls = {
  { 
    owner = "datreeio",
    repo =  "CRDs-catalog",
    path = "cloudflare-operator.io?ref=main"
  }
}

function M.load()
  local urls = util.fetch_gh_download_urls_recursive("datreeio", "CRDs-catalog", "")
  vim.notify(vim.inspect(urls), vim.log.levels.INFO)
  if urls == nil then return nil end

  local schemas = {}
  for _, item in ipairs(urls) do
    local name = item:match [[.*/([^/]+/[^/]+)%.json$]]
    name = name and name:gsub("_", "/") or item

    table.insert(schemas, {
      name = name,
      url = item,
    })
  end

  return M.crd_urls
end

return M
