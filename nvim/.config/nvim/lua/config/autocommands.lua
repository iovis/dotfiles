local config_augroup = vim.api.nvim_create_augroup("user_config", { clear = true })

---Check if current buffer is in ignored filetypes
---@param ignored_filetypes string[]
---@return boolean
local function in_ignored_filetypes(ignored_filetypes)
  return vim.bo.filetype and vim.tbl_contains(ignored_filetypes, vim.bo.filetype)
end

---- Resize splits if window got resized
-- vim.api.nvim_create_autocmd("VimResized", {
--   desc = "Resize splits on window resize",
--   group = config_augroup,
--   callback = function()
--     vim.cmd("wincmd =")
--   end,
-- })

---- Autosave on focus lost
local function save_buffer(buffer)
  if not vim.api.nvim_buf_is_valid(buffer) or not vim.api.nvim_buf_is_loaded(buffer) then
    return
  end

  local bo = vim.bo[buffer]
  if bo.buftype ~= "" or bo.readonly or not bo.modifiable or not bo.modified then
    return
  end

  local name = vim.api.nvim_buf_get_name(buffer)
  if name == "" then
    return
  end

  local ok, err = pcall(vim.api.nvim_buf_call, buffer, function()
    vim.cmd("silent update ++p")
  end)

  if not ok then
    vim.notify(("Autosave failed for %s: %s"):format(name, err), vim.log.levels.ERROR)
  end
end

vim.api.nvim_create_autocmd("BufLeave", {
  desc = "Autosave file buffer on leave",
  group = config_augroup,
  nested = true,
  callback = function(event)
    save_buffer(event.buf)
  end,
})

vim.api.nvim_create_autocmd("FocusLost", {
  desc = "Autosave file buffers on focus lost",
  group = config_augroup,
  nested = true,
  callback = function()
    for _, buffer in ipairs(vim.api.nvim_list_bufs()) do
      save_buffer(buffer)
    end
  end,
})

---- Remove trailing whitespace on save
vim.api.nvim_create_autocmd("BufWritePre", {
  desc = "Clean trailing whitespace",
  group = config_augroup,
  callback = function()
    if vim.g.autoformat then
      local view = vim.fn.winsaveview()
      vim.cmd([[keepjumps keeppatterns %s/\s\+$//e]])
      vim.fn.winrestview(view)
    end
  end,
})

---- Go to last known position when open a buffer
vim.api.nvim_create_autocmd("BufWinEnter", {
  desc = "Go to last known position of a buffer",
  group = config_augroup,
  callback = function()
    local ignored_filetypes = {
      "fugitive",
      "git",
      "gitcommit",
    }

    if in_ignored_filetypes(ignored_filetypes) then
      return
    end

    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)

    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

---- Close some filetypes with [q]
vim.api.nvim_create_autocmd("FileType", {
  desc = "Close with [q]",
  group = config_augroup,
  pattern = {
    "dbout",
    "diff",
    "fugitiveblame",
    "gitsigns-blame",
    "help",
    "httpResult",
    "notify",
    "qf",
    "redir",
    "startuptime",
    "tsplayground",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", {
      buf = event.buf,
      nowait = true,
    })
  end,
})

vim.api.nvim_create_autocmd("CmdwinEnter", {
  desc = "Close the command-line window with q",
  group = config_augroup,
  pattern = { ":", "\\/", "\\?" },
  callback = function(event)
    vim.keymap.set("n", "q", "<cmd>close<cr>", {
      buf = event.buf,
      nowait = true,
      desc = "Close command-line window",
    })
  end,
})

---- Map [q] to close if reading from STDIN
vim.api.nvim_create_autocmd("StdinReadPost", {
  callback = function()
    vim.keymap.set("n", "<leader>x", "<cmd>qa!<cr>", { buf = 0 })
    vim.keymap.set("n", "q", "<cmd>qa!<cr>", {
      buf = 0,
      nowait = true,
    })
  end,
})

---- Highlight on yank
vim.api.nvim_create_autocmd({ "TextYankPost" }, {
  desc = "Highlight on yank",
  group = config_augroup,
  pattern = "*",
  callback = function()
    vim.hl.hl_op({ timeout = 75 })
  end,
})

vim.api.nvim_create_autocmd("TermOpen", {
  desc = "Terminal buffer settings",
  group = config_augroup,
  pattern = "*",
  callback = function(event)
    vim.wo.cursorline = false
    vim.wo.foldcolumn = "0"
    vim.wo.list = false
    vim.wo.number = false
    vim.wo.relativenumber = false
    vim.wo.signcolumn = "no"
    vim.wo.statuscolumn = " "
    vim.wo.wrap = false

    vim.cmd.startinsert()

    local opts = { buf = event.buf, nowait = true }
    vim.keymap.set("n", "d", "<c-d>", opts)
    vim.keymap.set("n", "u", "<c-u>", opts)
    vim.keymap.set("n", "q", "i", opts)

    vim.keymap.set("n", "<down>", "i<down>", opts)
    vim.keymap.set("n", "<left>", "i<left>", opts)
    vim.keymap.set("n", "<right>", "i<right>", opts)
    vim.keymap.set("n", "<up>", "i<up>", opts)
  end,
})
