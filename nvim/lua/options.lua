vim.g.mapleader = " "
vim.g.maplocalleader = "g"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 8
vim.opt.expandtab = true -- use spaces instead of tabs
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.mouse = "a"
vim.opt.showmode = false          -- I already show that in lualine

vim.opt.clipboard = "unnamedplus" -- Sync clipboard between OS and Neovim.
-- if this doesnt work do sudo pacman -S wl-clipboard

-- save undo history to a file
vim.opt.undofile = true
if vim.loop.os_uname().sysname == "Windows" or vim.loop.os_uname().sysname == "Windows_NT" then
  vim.opt.undodir = os.getenv("HOMEPATH") .. "/.nvim/undodir"
elseif vim.loop.os_uname().sysname == "Linux" then
  vim.opt.undodir = os.getenv("HOME") .. "/.nvim/undodir"
end
vim.cmd("packadd nvim.undotree")
vim.keymap.set("n", "<leader>u", require("undotree").open, { desc = "Undotree" })
-- vim.opt.shortmess = vim.opt.shortmess + 'u'

-- no swap file, auto sync instances
vim.opt.swapfile = false
vim.opt.updatetime = 60 -- this both for swapfile (which is disabled) and CursorHold which is used for some plugins

-- incsearch
vim.opt.inccommand = "split" -- preview replace changes on a split
vim.opt.ignorecase = true
vim.opt.smartcase = true
-- vim.keymap.set("n", "<Esc>", "<CMD>nohlsearch<CR>") -- reset hl with esc
-- remove HL and also remove multicursors
vim.keymap.set("n", "<Esc>", function()
  vim.cmd("nohlsearch")
  local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end)

vim.opt.signcolumn = "yes"
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.wrap = false
vim.opt.linebreak = true -- when wrap is enabled, wrap whole words

-- multiline diagnostic messages
vim.diagnostic.config({
  virtual_text = true, -- oneline
  -- virtual_lines = true, -- multiline
})


-- NOTE this is done now by "rachartier/tiny-glimmer.nvim"
-- highlight briefly when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.hl.hl_op({ higroup = 'Visual', timeout = 100 })
  end,
})

-- set terminal title to filename and to "bash" when exiting
vim.opt.titleold = "bash"
vim.opt.title = true
local title = function()
  local dir = ""
  for w in string.gmatch(vim.fn.getcwd(), "/.[^/]+") do
    -- only the last occurance in dir
    dir = w
  end
  dir = string.gsub(dir, "/", "")
  return "NVIM | " .. dir
end
vim.opt.titlestring = title()

-- this hack here is to preserve whitespaces when using o<Esc> in order to paste on new line
vim.opt.cpoptions:append("I") -- don't remove autoindent when changing lines on empty line
vim.keymap.set("n", "o", "o<Up><Down>", { noremap = true })
vim.keymap.set("n", "O", "O<Down><Up>", { noremap = true })
-- this is hack to automatically indent empty lines with correct indentation when going to insert mode
local autoindent_empty_line = function(key)
  local line = vim.fn.getline("."):gsub("^%s+", "") -- get line and trim whitespaces
  if line == "" then
    return '"_cc'
  else
    return key
  end
end
vim.keymap.set("n", "i", function() return autoindent_empty_line("i") end, { expr = true, noremap = true })
vim.keymap.set("n", "a", function() return autoindent_empty_line("a") end, { expr = true, noremap = true })

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic [E]rror messages" })

-- paste by default doesnt copy to buffer
vim.keymap.set({ "v" }, "p", [["_dp]], { noremap = true })
vim.keymap.set({ "v" }, "P", [["_dP]], { noremap = true })
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { noremap = true, desc = "Delete to void" })
vim.keymap.set({ "n", "v" }, "<leader>x", [["_x]], { noremap = true, desc = "Delete to void" })


-- trigger softwrap for the current buffer
vim.keymap.set('n', '<leader>tw', ':setlocal wrap!<CR>', { desc = 'Toggle soft wrap' })

-- shortcuts
vim.keymap.set({ "n", "v" }, "<C-s>", ":w<CR>", { desc = "Save" })
vim.keymap.set({ "n", "v" }, "<leader>w", "<C-w>", { noremap = true })
vim.keymap.set({ "n", "v" }, "<C-w>", "<nop>", { noremap = true }) -- remove normal mapping (doesnt work lol)

vim.keymap.set({ "i" }, "<C-u>", "<nop>", { desc = "fucking nothing" })
vim.keymap.set({ "n" }, "1099;133u", "<nop>", { desc = "fucking nothing" })
vim.keymap.set({ "n", "v", "x" }, "s", "<nop>") -- s does nothing as its the same as c
vim.keymap.set({ "n", "v", "x" }, "S", "<nop>") -- use it for something else instead
-- vim.keymap.set({ "n", "v", "x" }, "q:", ":q")                   -- fuck that
-- remapping q works different from other keymaps. because q: nonremapped doesnt wait for : input
-- if you remap however it starts waiting which is annoying

vim.keymap.set({ "n", "v", "x" }, "q", "<nop>") -- macro on Q
-- vim.keymap.set({ "n", "v", "x" }, "Q", "q", { noremap = true }) -- macro on Q

-- better movement in wrapped text
vim.keymap.set("n", "j", function()
  return vim.v.count == 0 and "gj" or "j"
end, { expr = true, silent = true, noremap = true, desc = "Down" })
vim.keymap.set("n", "k", function()
  return vim.v.count == 0 and "gk" or "k"
end, { expr = true, silent = true, noremap = true, desc = "Up" })

-- cewl cursor shader
if vim.g.neovide then
  vim.g.neovide_cursor_vfx_mode = "pixiedust"
end

-- jq format this file
vim.keymap.set("n", "<leader>jq", function()
  vim.cmd([[:%!jq .]])
end, { desc = "Format JSON file with jq" })
