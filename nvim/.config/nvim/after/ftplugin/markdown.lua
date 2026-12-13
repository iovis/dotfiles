local u = require("config.utils")

----Surround settings
local list_pattern = "^%s*()%- ().*()()$"
local task_pattern = "^%s*()%- %[[ xX]%] ().*()()$"

vim.b.minisurround_config = {
  custom_surroundings = {
    i = {
      input = { "_().-()_" },
      output = { left = "_", right = "_" },
    },
    s = {
      input = { "%*%*().-()%*%*" },
      output = { left = "**", right = "**" },
    },
    l = {
      input = function()
        local line = vim.api.nvim_get_current_line()
        return { line:find(task_pattern) and task_pattern or list_pattern }
      end,
      output = { left = "- ", right = "" },
    },
    t = {
      input = { task_pattern },
      output = { left = "- [ ] ", right = "" },
    },
  },
}

-- LSP Markdown buffers use buftype=nofile
if vim.bo.buftype == "" then
  vim.opt_local.conceallevel = 0
end

vim.opt_local.concealcursor = "n" -- Keep current line concealed in normal mode
vim.opt_local.spelllang = "en_us"
vim.opt_local.spell = true
vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2

vim.opt_local.formatoptions:append("tcroqnl1jp")

-- Allow *, -, +, ?, > to auto-create the character on line change
vim.opt_local.comments = "b:*,b:- [ ],b:- [x],b:-,n:>"

vim.keymap.set("n", "yoc", function()
  vim.opt_local.conceallevel = vim.wo.conceallevel == 2 and 0 or 2
end, { buf = 0, desc = "Toggle conceallevel" })

vim.keymap.set("n", "gd", Snacks.image.hover, {
  desc = "Preview image",
  buf = 0,
})

---An incredibly over-engineered task toggler to learn a bit of Treesitter
---@param mode string
local function toggle_checkbox(mode)
  local start_row = vim.fn.line("'[") - 1
  local end_row = start_row + 1

  -- If visual mode, take range instead
  if mode:find("[vV]") then
    -- `< and `> won't work here because you have to exit visual mode
    -- for those to get registered
    local range = { vim.fn.getpos("v")[2], vim.fn.line(".") }
    start_row = math.min(unpack(range)) - 1
    end_row = math.max(unpack(range))
  end

  -- NOTE: this would look for /queries/markdown_inline/images.scm
  --   local query = vim.treesitter.query.get('markdown_inline', 'images')
  local tasks = vim.treesitter.query.parse(
    "markdown",
    [[
      [
        (task_list_marker_checked)   @checked
        (task_list_marker_unchecked) @unchecked
      ]
    ]]
  )

  -- Run query in the selected lines
  for id, node in tasks:iter_captures(u.ts.root_node(), 0, start_row, end_row) do
    local capture = tasks.captures[id]

    if capture == "checked" then
      u.ts.replace(node, "[ ]")
    elseif capture == "unchecked" then
      u.ts.replace(node, "[x]")
    end
  end
end

vim.keymap.set("n", "yox", function()
  -- Setting 'operatorfunc' allows for dot-repeats
  -- See: https://gist.github.com/kylechui/a5c1258cd2d86755f97b10fc921315c3
  vim.o.operatorfunc = toggle_checkbox

  -- Sending `g@` back would wait for a motion.
  -- Giving `l` keeps the cursor in place
  return "g@l"
end, { buf = 0, expr = true, desc = "Toggle checkbox" })

vim.keymap.set("x", "X", function()
  toggle_checkbox(vim.fn.mode())
end, { buf = 0, desc = "Toggle checkbox" })
