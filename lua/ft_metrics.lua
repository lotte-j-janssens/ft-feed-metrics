local M = {}
function M.emit(gz_path, quiet)
  local lines = vim.fn.systemlist({"gzip", "-dc", gz_path})
  local counts = {}
  for _, l in ipairs(lines) do
    local ft = l:match("ft=([%w_]+)")
    if ft then counts[ft] = (counts[ft] or 0) + 1 end
  end
  for ft, n in pairs(counts) do
    if not quiet then print(string.format('nvim_ft_override_total{ft="%s"} %d', ft, n)) end
  end
end
return M