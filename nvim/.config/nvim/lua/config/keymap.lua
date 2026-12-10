---- Insert mode
-- Exit
vim.keymap.set("i", "kj", "<esc>")
vim.keymap.set("i", "KJ", "<esc>")
vim.keymap.set("i", "Kj", "<esc>")

-- Quick expansions
vim.keymap.set("i", "<m-,>", "<c-o>A,")
vim.keymap.set("i", "<m-.>", "<c-o>A.")
vim.keymap.set("i", "<m-;>", "<c-o>A;")
vim.keymap.set("i", "<m-:>", "<c-o>A:")

-- Append character and open new line
local line_ending = {
  c = ";",
  cpp = ";",
  javascript = ";",
  python = ":",
  rust = ";",
  typescript = ";",
  zig = ";",
}

vim.keymap.set("i", "<m-cr>", function()
  local char = line_ending[vim.bo.filetype] or ""

  return "<c-o>A" .. char .. "<cr>"
end, { expr = true })

-- Movement
vim.keymap.set("i", "<m-left>", "<s-left>")
vim.keymap.set("i", "<m-right>", "<s-right>")
vim.keymap.set("i", "<m-h>", "<s-left>")
vim.keymap.set("i", "<m-l>", "<c-o>e<right>")
vim.keymap.set("i", "<m-bs>", "<c-w>")

vim.keymap.set("i", "<c-a>", "<home>")
vim.keymap.set("i", "<c-e>", "<end>")

vim.keymap.set("i", "<m-O>", "<esc>O")
vim.keymap.set("i", "<m-o>", "<esc>o")

---- Terminal mode
vim.keymap.set("t", "<c-/>", [[<c-\><c-n>]])
vim.keymap.set("t", "<c-_>", [[<c-\><c-n>]])

---- Operator pending mode (text objects)
-- Whole WORD is kinda awkward to press
vim.keymap.set({ "o", "x" }, "ao", "aW")
vim.keymap.set({ "o", "x" }, "io", "iW")
vim.keymap.set({ "o", "x" }, "ag", "aW")
vim.keymap.set({ "o", "x" }, "ig", "iW")

---- Command mode
vim.keymap.set("c", "kj", "<c-f>")
vim.keymap.set("c", "<m-p>", "<c-r>=fnameescape(expand('%:.:h')).'/'<cr>")
vim.keymap.set("c", "<m-r>", "<c-b>R <c-e>")

vim.keymap.set("c", ";", function()
  if vim.fn.getcmdpos() == 1 and vim.fn.getcmdtype() == ":" then
    -- open the command editor on the last line
    return "<c-f>k$"
  end

  return ";"
end, { expr = true })

vim.keymap.set("c", "/", function()
  if vim.fn.getcmdpos() == 1 and vim.fn.getcmdtype() == "/" then
    return "<c-f>k$"
  end

  return "/"
end, { expr = true })

-- Movement
vim.keymap.set("c", "<m-left>", "<s-left>")
vim.keymap.set("c", "<m-right>", "<s-right>")
vim.keymap.set("c", "<m-h>", "<s-left>")
vim.keymap.set("c", "<m-l>", "<s-right>")
vim.keymap.set("c", "<m-bs>", "<c-w>")

vim.keymap.set("c", "<c-a>", "<c-b>")
vim.keymap.set("c", "<c-b>", "<nop>")

vim.keymap.set("c", "<c-j>", "<down>")
vim.keymap.set("c", "<c-k>", "<up>")

---- Normal/Visual modes
vim.keymap.set("n", "'", "<nop>")
vim.keymap.set("n", "<leader>a", "<nop>")
vim.keymap.set("n", "<leader>f", "<nop>")
vim.keymap.set("n", "<leader>s", "<nop>")
vim.keymap.set("n", "<leader>u", "<nop>")
vim.keymap.set({ "n", "x" }, "<space>", "<nop>")
vim.keymap.set({ "n", "x" }, "<s-space>", "<leader>", { remap = true })

-- Buffers
vim.keymap.set("n", "<bs>", "<c-^>")

vim.keymap.set("n", "<leader>q", "<cmd>%bdelete<cr>")
vim.keymap.set("n", "<leader>Q", "<cmd>%bdelete|e#|bd#<cr>")
vim.keymap.set("n", "<leader>b", "<cmd>bd!<cr>")

vim.keymap.set("n", "<leader>e", ":e!<space>")
vim.keymap.set("n", "<leader>E", ":e! <c-r>=fnameescape(expand('%:.:h')).'/'<cr>")
vim.keymap.set("n", "<leader>n", "<cmd>enew<cr>")
vim.keymap.set("n", "<leader>W", ":saveas <c-r>=fnameescape(expand('%:.:h')).'/'<cr>")

-- Editing
vim.keymap.set("n", "J", "m`J``")

vim.keymap.set("n", "<m-j>", "<cmd>m+<cr>==")
vim.keymap.set("n", "<m-k>", "<cmd>m-2<cr>==")
vim.keymap.set("x", "<m-j>", ":m'>+<cr>`<my`>mzgv=gv`yo`z", { silent = true })
vim.keymap.set("x", "<m-k>", ":m'<-2<cr>`>my`<mzgv=gv`yo`z", { silent = true })

vim.keymap.set("n", "<m-o>", "m`o<esc>``")
vim.keymap.set("n", "<m-O>", "m`O<esc>``")

vim.keymap.set({ "n", "x" }, "<leader>fi", ":%!", { desc = "Filter through program" })
vim.keymap.set("n", "<leader>fo", "gg=G")
vim.keymap.set("n", "<leader>C", ":%!column -t<cr>", { desc = "Format as columns" })
vim.keymap.set("x", "<leader>C", ":!column -t<cr>", { desc = "Format as columns" })

vim.keymap.set("n", "g2", "m`:set shiftwidth=2 softtabstop=2 expandtab | retab<cr>gg=G``")
vim.keymap.set("n", "g4", "m`:set shiftwidth=4 softtabstop=4 expandtab | retab<cr>gg=G``")

vim.keymap.set("x", "<", "<gv")
vim.keymap.set("x", ">", ">gv")

vim.keymap.set("n", "gy", "`[v`]", { desc = "Select last inserted text (clobbered after save!)" })

-- Editor
vim.keymap.set({ "n", "x" }, ";", ":")
vim.keymap.set("n", "<leader>x", "<cmd>qa<cr>")
vim.keymap.set("n", "<leader>X", "<cmd>qa!<cr>")
vim.keymap.set("n", "<leader>w", function()
  if not vim.v.cascading then
    vim.cmd("w! ++p")
  end
end, { desc = "Save buffer" })

-- Macros
vim.keymap.set("n", "Q", "@q")
vim.keymap.set("x", "Q", ":norm @q<cr>", { silent = true })

-- Movement
vim.keymap.set({ "n", "x" }, "j", function()
  return vim.v.count == 0 and "gj" or "j"
end, { expr = true })
vim.keymap.set({ "n", "x" }, "k", function()
  return vim.v.count == 0 and "gk" or "k"
end, { expr = true })

vim.keymap.set({ "n", "x", "o" }, "H", "^")
vim.keymap.set({ "n", "x", "o" }, "L", "$")

vim.keymap.set("n", "<s-up>", "[c", { remap = true })
vim.keymap.set("n", "<s-down>", "]c", { remap = true })

vim.keymap.set("n", "<c-p>", "<c-i>")

-- Multicursor
local multicursor_namespace = vim.api.nvim_create_namespace("nvim.multicursor")
vim.keymap.set("n", "<Esc>", function()
  if #vim.api.nvim_buf_get_extmarks(0, multicursor_namespace, 0, -1, { limit = 1 }) > 0 then
    vim.api.nvim_buf_clear_namespace(0, multicursor_namespace, 0, -1)
  else
    vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })
  end
end, { desc = "Clear multicursors" })

vim.keymap.set({ "n", "x" }, "{", "Q", { desc = "Toggle multicursor" })
vim.keymap.set({ "n", "x", "o" }, "g{", "gQ", { desc = "Restore multicursors" })
vim.keymap.set({ "n", "x" }, ")", "zq", { desc = "Place multicursors with a motion" })
vim.keymap.set({ "n", "x" }, "|", "q=", { desc = "Toggle multicursor follow mode" })
vim.keymap.set({ "n", "x", "o" }, "<C-,>", "[C", { desc = "Jump to previous multicursor" })
vim.keymap.set({ "n", "x", "o" }, "<C-.>", "]C", { desc = "Jump to next multicursor" })

-- Panes
vim.keymap.set("n", "<leader>v", "<c-w>v")
vim.keymap.set("n", "<leader>V", "<cmd>botright vsplit<cr>")
vim.keymap.set("n", "<leader>h", "<c-w>s")
vim.keymap.set("n", "<leader>S", "<cmd>botright split<cr>")

vim.keymap.set("n", "<leader>c", "<c-w>c")
vim.keymap.set("n", "<leader>0", "<c-w>=")
vim.keymap.set("n", "<leader>=", "<c-w>=")

vim.keymap.set("n", "<leader>H", "<c-w>H")
vim.keymap.set("n", "<leader>J", "<c-w>J")
vim.keymap.set("n", "<leader>K", "<c-w>K")
vim.keymap.set("n", "<leader>L", "<c-w>L")

vim.keymap.set("n", "M", "<c-w>o")
vim.keymap.set("n", "<leader>m", "<c-w>_<c-w>|")

local function maximize_pane()
  local cmdheight = vim.o.cmdheight
  local width = math.floor(vim.o.columns * 0.66)
  local height = math.floor(vim.o.lines * 0.66)

  vim.api.nvim_win_resize(0, width, height)
  vim.cmd("normal! 0")

  vim.o.cmdheight = cmdheight
end

vim.keymap.set("n", "<c-cr>", maximize_pane, { desc = "Maximize pane" })
vim.keymap.set("n", "<c-m>", maximize_pane, { desc = "Maximize pane" })

-- Copy/Paste
vim.keymap.set("n", "Y", "y$")

vim.keymap.set("n", "p", [[p<cmd>normal! `[v`]=<cr>]])
vim.keymap.set("n", "P", [[P<cmd>normal! `[v`]=<cr>]])
vim.keymap.set("n", "gp", "p")
vim.keymap.set("n", "gP", "P")
vim.keymap.set("n", "zp", '"0p')
vim.keymap.set("n", "zP", '"0P')

vim.keymap.set("x", "p", "P") -- don't copy selected text to unnamed register
vim.keymap.set("x", "P", "p")

vim.keymap.set("x", "D", "yP`<^") -- Duplicate visual selection

vim.keymap.set({ "n", "x" }, "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+y$')
vim.keymap.set("n", "<leader>d", '"+d')
vim.keymap.set("n", "<leader>D", '"+d$')

vim.keymap.set("n", "yp", function()
  local path = vim.fn.expand("%:.")
  vim.fn.setreg("0", path)
  vim.notify('Yanked "' .. path .. '"')
end, { desc = "Yank current buffer's path" })

vim.keymap.set("n", "<leader>yp", function()
  local path = vim.fn.expand("%:.")
  vim.fn.setreg("+", path)
  vim.notify('Copied "' .. path .. '" to the clipboard!')
end, { desc = "Copy current buffer's path to clipboard" })

vim.keymap.set("n", "yP", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("0", path)
  vim.notify('Yanked "' .. path .. '"')
end, { desc = "Yank current buffer's full path" })

vim.keymap.set("n", "<leader>yP", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  vim.notify('Copied "' .. path .. '" to the clipboard!')
end, { desc = "Copy current buffer's full path to clipboard" })

vim.keymap.set("n", "yn", function()
  local path = vim.fn.expand("%:.") .. ":" .. vim.fn.line(".")
  vim.fn.setreg("0", path)
  vim.notify('Yanked "' .. path .. '"')
end, { desc = "Yank current buffer's path and line number" })

vim.keymap.set("n", "<leader>yn", function()
  local path = vim.fn.expand("%:.") .. ":" .. vim.fn.line(".")
  vim.fn.setreg("+", path)
  vim.notify('Copied "' .. path .. '" to the clipboard!')
end, { desc = "Copy current buffer's path and line number to clipboard" })

vim.keymap.set("x", "<leader>n", function()
  local line_start = vim.fn.line("v")
  local line_end = vim.fn.line(".")

  if line_start > line_end then
    line_start, line_end = line_end, line_start
  end

  local location = line_start == line_end and tostring(line_start) or (line_start .. "-" .. line_end)
  local path = ("%s:%s"):format(vim.fn.expand("%:."), location)

  vim.api.nvim_input("<Esc>")

  vim.fn.setreg("+", path)
  vim.notify('Copied "' .. path .. '" to the clipboard!')
end, { desc = "Copy currently selected file and range" })

-- Quickfix/Location list
vim.keymap.set("n", "<up>", "<cmd>cprevious<cr>")
vim.keymap.set("n", "<down>", "<cmd>cnext<cr>")
vim.keymap.set("n", "<c-s-up>", "<cmd>cpfile<cr>")
vim.keymap.set("n", "<c-s-down>", "<cmd>cnfile<cr>")

vim.keymap.set("n", "<left>", "<cmd>lprevious<cr>")
vim.keymap.set("n", "<c-s-left>", "<cmd>lpfile<cr>")
vim.keymap.set("n", "<right>", "<cmd>lnext<cr>")
vim.keymap.set("n", "<c-s-right>", "<cmd>lnfile<cr>")

vim.keymap.set("n", "+", function()
  if vim.fn.getqflist({ winid = 1 }).winid == 0 then
    vim.cmd("botright copen")
  else
    vim.cmd("cclose")
  end
end, { desc = "QuickFix Toggle" })

-- Repeat
vim.keymap.set("n", "<leader>.", "@:")
vim.keymap.set("x", ".", ":normal .<cr>", { silent = true })

-- Replace
vim.keymap.set("n", "R", "m`ciw<c-r>0<esc>``")
vim.keymap.set("x", "R", '"0p')

-- Search
vim.keymap.set("n", "<leader>;", function()
  -- TODO: hlsearch hides multicursors, so may need to hide till fixed
  -- vim.api.nvim_buf_clear_namespace(0, multicursor_namespace, 0, -1)
  vim.cmd.nohlsearch()
  vim.cmd.diffupdate()
  vim.cmd.echon()
end, { desc = "Clear multicursors, search highlights, and output; refresh diff" })

vim.keymap.set("n", "*", [[:let @/= '\<' . expand('<cword>') . '\>' <bar> set hls <cr>]], { silent = true })
vim.keymap.set("x", "*", [[y:let @/= '\V' . escape(@@, '/\') <bar> set hls <bar> normal! /<cr>]], { silent = true })

-- Tabs
vim.keymap.set("n", "'q", "<cmd>tabonly<cr>")
vim.keymap.set("n", "<m-h>", "<cmd>tabprevious<cr>")
vim.keymap.set("n", "<m-l>", "<cmd>tabnext<cr>")
vim.keymap.set("n", "<m-,>", "<cmd>tabmove -1<cr>")
vim.keymap.set("n", "<m-.>", "<cmd>tabmove +1<cr>")
vim.keymap.set("n", "<s-tab>", "<cmd>tabclose<cr>")
vim.keymap.set("n", "<leader>t", "<cmd>tabnew<cr>")

for i = 1, 5 do
  vim.keymap.set("n", ("<M-%s>"):format(i), function()
    if i <= vim.fn.tabpagenr("$") then
      vim.cmd.tabnext(i)
    end
  end, { desc = "Go to tab " .. i })
end

vim.keymap.set("n", "<leader><tab>", function()
  local number_of_windows = #vim.api.nvim_tabpage_list_wins(0)

  if number_of_windows == 1 then
    vim.cmd("tab sbuffer")
  else
    vim.cmd.wincmd("T")
  end
end, { desc = "Tab with current buffer" })

-- Tags
vim.keymap.set("n", "t", "<c-]>", { remap = true })
vim.keymap.set("n", "T", "g]")

-- Treesitter
vim.keymap.set("x", "<up>", "an", { remap = true, desc = "[Treesitter] Increase selection" })
vim.keymap.set("x", "<down>", "in", { remap = true, desc = "[Treesitter] Decrease selection" })
vim.keymap.set("x", "<left>", "[n", { remap = true, desc = "[Treesitter] Previous sibling" })
vim.keymap.set("x", "<right>", "]n", { remap = true, desc = "[Treesitter] Next sibling" })

---- Quick File access
-- Config files
vim.keymap.set("n", "<leader>uf", "<cmd>EditFtplugin<cr>")
vim.keymap.set("n", "<leader>uF", ":EditFtplugin<space>")

-- Notes
-- vim.keymap.set("n", "<leader>N", function()
--   local note = string.format("notes/%s.md", vim.fn.strftime("%F"))
--   vim.cmd.edit(note)
-- end, { desc = "Open daily note" })

-- Project files
vim.keymap.set("n", "<leader>ua", "<cmd>e! AGENTS.md<cr>")
vim.keymap.set("n", "<leader>ub", "<cmd>e! build.zig<cr>")
vim.keymap.set("n", "<leader>uc", "<cmd>e! Cargo.toml<cr>")
vim.keymap.set("n", "<leader>uC", "<cmd>e! CMakeLists.txt<cr>")
vim.keymap.set("n", "<leader>ue", "<cmd>e! .env<cr>")
vim.keymap.set("n", "<leader>ug", "<cmd>e! Gemfile<cr>")
vim.keymap.set("n", "<leader>ui", "<cmd>e! .gitignore<cr>")
vim.keymap.set("n", "<leader>uj", "<cmd>e! justfile<cr>")
vim.keymap.set("n", "<leader>um", "<cmd>e! mise.toml<cr>")
vim.keymap.set("n", "<leader>uM", "<cmd>e! Makefile<cr>")
vim.keymap.set("n", "<leader>up", "<cmd>e! package.json<cr>")
vim.keymap.set("n", "<leader>ur", "<cmd>e! README.md<cr>")
vim.keymap.set("n", "<leader>uv", "<cmd>e! .nvim.lua<cr>")
vim.keymap.set("n", "<leader>ux", "<cmd>e! .git/info/exclude<cr>")
vim.keymap.set("n", "<leader>uX", "<cmd>e! xmake.lua<cr>")

---- Toggle Settings
vim.keymap.set("n", "yoC", ":set cursorcolumn!<cr>")
vim.keymap.set("n", "yod", ":<c-r>=&diff ? 'windo diffoff' : 'windo diffthis'<cr><cr>")
vim.keymap.set("n", "yoh", ":set hlsearch!<cr>")
vim.keymap.set("n", "yoi", ":set list!<cr>")
vim.keymap.set("n", "yol", ":set cursorline!<cr>")
vim.keymap.set("n", "yon", ":set number!<cr>")
vim.keymap.set("n", "yor", ":set relativenumber!<cr>")
vim.keymap.set("n", "yoS", ":setlocal spell! spelllang=en_us<cr>")
vim.keymap.set("n", "yow", ":setlocal wrap!<cr>")

vim.keymap.set("n", "yoc", function()
  if vim.o.conceallevel == 2 then
    vim.o.conceallevel = 0
  else
    vim.o.conceallevel = 2
  end
end, { desc = "Toggle conceallevel" })

vim.keymap.set("n", "yoa", function()
  vim.g.autoformat = not vim.g.autoformat

  if vim.g.autoformat then
    vim.notify("Autoformat enabled")
  else
    vim.notify("Autoformat disabled")
  end
end, { desc = "Toggle autoformat" })

vim.keymap.set("n", "yoF", function()
  vim.g.foldcolumn = not vim.g.foldcolumn

  -- HACK: statuscol doesn't refresh properly
  local current_window = vim.api.nvim_get_current_win()
  vim.cmd("tabdo windo se nu!")
  vim.cmd("tabdo windo se nu!")
  vim.api.nvim_set_current_win(current_window)
  vim.cmd("redraw!")
end, { desc = "Toggle foldcolumn" })

vim.keymap.set("n", "yoW", function()
  if vim.opt.diff:get() then
    -- Toggle ignore whitespace in diff
    if vim.iter(vim.opt.diffopt:get()):find("iwhite") then
      vim.opt.diffopt:remove("iwhite")
      vim.notify("Ignore whitespace off")
    else
      vim.opt.diffopt:append("iwhite")
      vim.notify("Ignore whitespace on")
    end
  else
    -- Toggle autowidth
    if vim.bo.textwidth == 0 then
      vim.bo.textwidth = 80
      vim.opt_local.formatoptions:append("a")
      vim.notify("Autowidth enabled [80]")
    else
      vim.bo.textwidth = 0
      vim.opt_local.formatoptions:remove("a")
      vim.notify("Autowidth disabled")
    end
  end
end, { desc = "Toggle autowidth/ignore whitespace in diff" })

vim.keymap.set("n", "yoz", function()
  if vim.o.scrolloff == vim.g.scrolloff then
    vim.o.scrolloff = 999
    vim.o.scrolloffpad = 1
    vim.cmd.normal("zz")
  else
    vim.o.scrolloff = vim.g.scrolloff
    vim.o.scrolloffpad = 0
  end
end, { desc = "Toggle scroll lock" })

---- Misc
vim.keymap.set("n", "gcu", "gcgc", { remap = true })
vim.keymap.set("n", "m<space>", ":vertical Man<space>")
vim.keymap.set("n", "U", function()
  require("undotree").open({ command = "40vnew" })
end)

vim.keymap.set("n", "<leader><enter>", "<cmd>e!<cr>")
vim.keymap.set("n", "<leader>fs", ":se ft=")
vim.keymap.set("n", "<leader>fp", ":se ft?<cr>")
vim.keymap.set("n", "<leader>P", ":R=")
vim.keymap.set({ "n", "x" }, "<leader>,", ":!")
vim.keymap.set("n", "<leader><", ":R! !")
vim.keymap.set("x", "<leader>I", "y:R! !<c-r>0<cr>")

vim.keymap.set("n", "<leader>M", "<cmd>10R messages<cr>G")
vim.keymap.set("n", "'M", function()
  vim.cmd("messages clear")
  vim.notify("messages cleared")
end, { desc = "Clear messages" })

---- Global substitutions
vim.keymap.set({ "n", "x" }, "'g", ":g/\\v")
vim.keymap.set({ "n", "x" }, "'v", ":v/\\v")
vim.keymap.set({ "n", "x" }, "'l", function()
  return ':luado return "" .. line' .. ("<left>"):rep(9)
end, { expr = true, desc = "luado modify line" })
