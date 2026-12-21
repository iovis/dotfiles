local u = require("config.utils")
u.ex.abbrev("f", "find")

local function fuzzy_find_files(_text, _)
  local files = vim.fn.glob("`fd -H -E '.git' -E '.keep' --type file`", true, true)
  return files
  -- FIXME: blink v1 doesn't play well with `findfunc` (fixed in v2)
  -- return vim.fn.matchfuzzy(files, text)
end

vim.o.findfunc = fuzzy_find_files
