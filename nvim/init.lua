require("langmap_config")
require("options")

-- UI2 stuff
require("ui2stuff")

-- After much consideration I've decided to have a singular init.lua file with most config,
-- and only just a few extra files
-- all of the vim.pack.add() happens at once, setups happen below

vim.pack.add({
  -- libs
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
  { src = "https://github.com/yorickpeterse/nvim-tree-pairs" },
  { src = 'https://github.com/nvim-mini/mini.nvim' },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/MunifTanjim/nui.nvim" },

  -- colorschemes
  { src = "https://github.com/ficcdaf/ashen.nvim" },
  -- { src = "https://github.com/ember-theme/nvim",                         name = "ember" },
  -- { src = "https://github.com/WeiTing1991/suannhai.nvim" },
  -- { src = "https://github.com/sainnhe/everforest" },
  -- { src = "https://github.com/rezniqov/soviet.nvim" },

  -- must have
  { src = "https://github.com/rmagatti/auto-session" },
  { src = "https://github.com/karb94/neoscroll.nvim" },
  { src = "https://github.com/stevearc/oil.nvim" },
  { src = "https://github.com/ibhagwan/fzf-lua" },
  -- { src = "https://github.com/ThePrimeagen/harpoon",                     version = "harpoon2" },
  { src = "https://github.com/MunsMan/kitty-navigator.nvim" },
  { src = "https://github.com/nvim-lualine/lualine.nvim" },
  { src = "https://github.com/stevearc/quicker.nvim" },

  -- completion
  { src = "https://github.com/rafamadriz/friendly-snippets" },
  { src = "https://github.com/Saghen/blink.cmp",                         version = vim.version.range("*") },
  -- { src = "https://github.com/altermo/ultimate-autopair.nvim" },
  { src = "https://github.com/xzbdmw/clasp.nvim" },

  -- mason
  { src = "https://github.com/mason-org/mason.nvim" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/mason-org/mason-lspconfig.nvim" },

  -- dap
  { src = "https://github.com/mfussenegger/nvim-dap" },
  { src = "https://github.com/igorlfs/nvim-dap-view",                    version = vim.version.range("1.*") },
  { src = "https://github.com/mfussenegger/nvim-dap-python" },
  { src = "https://github.com/jedrzejboczar/nvim-dap-cortex-debug" },
  { src = "https://github.com/Jorenar/nvim-dap-disasm" },

  -- diff
  { src = "https://github.com/esmuellert/codediff.nvim" },
  { src = "https://github.com/CoreyKaylor/diffbandit.nvim" },
  { src = "https://github.com/NeogitOrg/neogit" },

  -- markdown
  { src = "https://github.com/yousefhadder/markdown-plus.nvim" },
  { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },

  -- misc
  { src = "https://github.com/chrisgrieser/nvim-early-retirement" },
  { src = "https://github.com/Bekaboo/dropbar.nvim" },
  { src = "https://github.com/0xdeadf1sh/AssemblyForNeovim" },
  { src = "https://github.com/hat0uma/csvview.nvim" },


  -- dumb shit
  { src = "https://github.com/RedEye-Developers/starfall.nvim" },

  -- langmapper
  { src = "https://github.com/Wansmer/langmapper.nvim" },
})


-- MINI
local moveopts = {
  mappings = {
    -- Move visual selection in Visual mode. Defaults are Alt (Meta) + hjkl.
    left = "<C-Left>",
    right = "<C-Right>",
    down = "<C-Down>",
    up = "<C-Up>",
    -- Move current line in Normal mode
    line_left = "<C-Left>",
    line_right = "<C-Right>",
    line_down = "<C-Down>",
    line_up = "<C-Up>",
  },
}
local hipatternsopts = {
  highlighters = {
    fixme = { pattern = "%f[%w]()FIX()%f[%W]", group = "MiniHipatternsFixme" },
    shitcode = { pattern = "%f[%w]()SHITCODE()%f[%W]", group = "MiniHipatternsFixme" },
    hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
    crutch = { pattern = "%f[%w]()CRUTCH()%f[%W]", group = "MiniHipatternsHack" },
    todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
    note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },
    warn = { pattern = "%f[%w]()WARN()%f[%W]", group = "MiniHipatternsHack" },
    important = { pattern = "%f[%w]()IMPORTANT()%f[%W]", group = require("mini.hipatterns").compute_hex_color_group("#FF5C00", 'bg') },
    hex_color = require("mini.hipatterns").gen_highlighter.hex_color(),
  },
}
local miniclue = require("mini.clue")
local clueopts = {
  triggers = {
    -- These are automatic triggers
    -- Leader triggers
    { mode = "n", keys = "<Leader>" },
    { mode = "x", keys = "<Leader>" },
    -- { mode = "n", keys = "<LocalLeader>" },
    -- { mode = "x", keys = "<LocalLeader>" },
    -- Built-in completion
    { mode = "i", keys = "<C-x>" },
    -- `g` key
    { mode = "n", keys = "g" },
    -- Marks
    { mode = "n", keys = "'" },
    { mode = "n", keys = "`" },
    { mode = "x", keys = "'" },
    { mode = "x", keys = "`" },
    -- Registers
    { mode = "n", keys = '"' },
    { mode = "x", keys = '"' },
    { mode = "i", keys = "<C-r>" },
    { mode = "c", keys = "<C-r>" },
    -- `z` key
    { mode = "n", keys = "z" },
    { mode = "x", keys = "z" },
  },
  clues = {
    -- These are custom triggers that are manually added
    miniclue.gen_clues.builtin_completion(),
    miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.z(),
    { mode = { 'n', 'v' }, keys = "<Leader>o",  desc = "Oil" },
    { mode = { 'n', 'v' }, keys = "<Leader>m",  desc = "Markdown" },
    { mode = { 'n', 'v' }, keys = "<Leader>g",  desc = "GIT" },
    { mode = { 'n', 'v' }, keys = "<Leader>gd", desc = "Git diffview" },
    { mode = { 'n', 'v' }, keys = "<Leader>s",  desc = "PICKERS" },
    { mode = { 'n', 'v' }, keys = "<Leader>t",  desc = "Toggles" },
    { mode = { 'n', 'v' }, keys = "<Leader>w",  desc = "doesnt work for some reason" },
    { mode = { 'n', 'v' }, keys = "<Leader>D",  desc = "DEBUG" },
  },
  window = {
    delay = 0,
    width = 'auto',
  },
}
local surroundopts = {
  mappings = {
    add = 'gsa',       -- Add surrounding in Normal and Visual modes
    delete = 'gsd',    -- Delete surrounding
    find = 'gsf',      -- Find surrounding (to the right)
    find_left = 'gsF', -- Find surrounding (to the left)
    highlight = 'gsh', -- Highlight surrounding
    replace = 'gsr',   -- Replace surrounding
    suffix_last = 'l', -- Suffix to search with "prev" method
    suffix_next = 'n', -- Suffix to search with "next" method
  },
}
local aiopts = {
  n_lines = 500,
  mappings = {
    -- disable these to get way for build-in incremental selection
    around_next = '',
    inside_next = '',
    around_last = '',
    inside_last = '',
  }
}
local operatoropts = {
  exchange = { prefix = "" },
  replace = { prefix = 's' },
  sort = { prefix = 'gS' }
}
local commentopts = {
  options = { ignore_blank_line = true }
}
local splitjoinopts = {
  mappings = { toggle = 'gJ' }
}

require("mini.icons").setup({})
require("mini.ai").setup(aiopts)
require("mini.align").setup({}) -- press gA to start
require("mini.operators").setup(operatoropts)
require("mini.move").setup(moveopts)
require("mini.hipatterns").setup(hipatternsopts)
require("mini.clue").setup(clueopts)
require("mini.surround").setup(surroundopts)
require("mini.comment").setup(commentopts)
require("mini.splitjoin").setup(splitjoinopts)
-- require("mini.diff").setup({})

vim.keymap.set("n", "<leader>tD", require("mini.diff").toggle_overlay, { desc = "Toggle inline diff" })
require("mini.icons").mock_nvim_web_devicons()


-- COLORSCHEMES
local ashen = require("ashen")
local colors = require("ashen.colors")
local ashen_opts = {
  colors = { background = "#1d1f21", blue = colors["orange_blaze"], g_0 = "#f0f0f0", g_10 = "#1d1d1c" },
  style_presets = { italic_comments = true },
  transparent = true,
  -- transparent = false,
  hl = {
    merge_override = {
      ["@constant"] = { "orange_smolder" },
      ["@function"] = { "g_0", { bold = true } },
      ["@function.call"] = { "g_0", { bold = true } },
      ["@function.builtin"] = { "g_0", { bold = true } },
      ["@function.method.call"] = { "g_0", { bold = true } },
      ["@string"] = { "green_light" },
      ["@operator"] = { "red_ember" },
      -- ["@operator"] = { "g_6" },
      ["@type"] = { "g_6" },
      ["@keyword.modifier"] = { "g_2" },
      ["@lsp.type.namespace"] = {},
      ["@lsp.type.property"] = { "g_4" },
      ["@constructor"] = { "orange_glow" },
      ["WinSeparator"] = { "grey" },
      ["@punctuation.delimiter"] = { "g_5" },
      ["LineNr"] = { "#3d3d3d" },
      -- ["@markup.raw"] = { "bg0" },
      ["@markup.list"] = { "orange_smolder" },
      ["@markup.list.checked"] = { "green_light" },
      ["@markup.list.unchecked"] = { "orange_smolder" },
      -- MiniDiff integration
      -- ["MiniDiffSignAdd"] = { fg = colors["olive_blaze"], bg = "#1d2f1e" },
      -- ["MiniDiffSignChange"] = { fg = colors["gold_glare"], bg = "#302a1c" },
      -- ["MiniDiffSignDelete"] = { fg = colors["rose_cinder"], bg = "#2f1d1d" },
      -- ["MiniDiffOverAdd"] = { fg = colors["olive_blaze"] },
      -- ["MiniDiffOverChange"] = { fg = colors["gold_glare"] },
      -- ["MiniDiffOverChangeBuf"] = { fg = colors["fg"] },
      -- ["MiniDiffOverContext"] = { fg = colors["base6"] },
      -- ["MiniDiffOverContextBuf"] = { fg = colors["fg"] },
      -- ["MiniDiffOverDelete"] = { fg = colors["rose_cinder"] },
    },
    link = {
      ["@boolean"] = "@constant",
      ["@number"] = "@constant",
      ["@number.float"] = "@constant",
      ["@lsp.type.class"] = "@constructor",
      ["@lsp.type.enum"] = "@lsp.type.class",
      ["@type.builtin"] = "@type",
      ["@keyword.modifier"] = "@keyword.type",
    },
  },
}
vim.opt.winborder = "rounded" -- borders for completion and hover

ashen.setup(ashen_opts)
vim.cmd.colorscheme("ashen")

local lualine_base_theme
local function sync_theme_bg()
  local bg = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg
  lualine_base_theme = require("lualine.utils.loader").load_theme("auto")
  if bg == nil then
    for _, group in ipairs({ "StatusLine", "StatusLineNC", "StatusLineTerm", "StatusLineTermNC" }) do
      local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
      if hl.bg then
        hl.bg = nil
        vim.api.nvim_set_hl(0, group, hl)
      end
    end
  end
  local color = bg and string.format("#%06x", bg) or "-1"
  vim.g.fzf_colors = vim.tbl_extend("force", vim.g.fzf_colors or {}, {
    ["bg"] = color,
    ["gutter"] = color,
  })
end
vim.api.nvim_create_autocmd("ColorScheme", { callback = sync_theme_bg })
sync_theme_bg()

require("starfall").setup({})
vim.cmd("StarfallStart")
vim.keymap.set("n", "<leader>sS", "<cmd>StarfallToggle<CR>", { desc = "Toggle starfall" })

-- TREESITTER
local ensure_installed_ts = {
  "bash",
  "c",
  "cmake",
  "diff",
  "go",
  "html",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "python",
  "regex",
  "toml",
  "vim",
  "vimdoc",
  "yaml",
  "zig"
}

require("nvim-treesitter").install(ensure_installed_ts)
require('tree-pairs').setup()

-- it must be in a group. also this is the only way it works for some reason
local group = vim.api.nvim_create_augroup("TreesitterSetup", { clear = true })
vim.api.nvim_create_autocmd('FileType', {
  group = group,
  desc = "Enable TreeSitter highlighting",
  callback = function(ev)
    local ft = ev.match
    local lang = vim.treesitter.language.get_lang(ft) or ft
    local buf = ev.buf
    pcall(vim.treesitter.start, buf, lang)
    vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

-- NEOSCROLL
local running_neovide = vim.g.neovide
if running_neovide == true then
  return
end
vim.schedule(function()
  vim.pack.add({
    { src = "https://github.com/karb94/neoscroll.nvim" }
  })
  require("neoscroll").setup({
    easing = "quadratic",
    performance_mode = false, -- disable treesitter
    hide_cursor = false,
    stop_eof = false,
  }
  )
end)

-- SESSIONS
require("auto-session").setup({ suppressed_dirs = { "~/", "~/Downloads", "/" } })


-- PICKER /FZF LUA
local map = vim.keymap.set
local fzf = require("fzf-lua")
fzf.setup({
  winopts = {
    border = "rounded",
  },
  ui_select = function(fzf_opts, items)
    return vim.tbl_deep_extend("force", fzf_opts, {
      winopts = {
        width = 0.5,
        height = math.floor(math.min(vim.o.lines * 0.8, #items + 4) + 0.5),
        preview = { hidden = "hidden" },
      },
    })
  end
})

map("n", "<leader>ss", fzf.builtin, { desc = "All pickers" })
-- find files
map("n", "ff", fzf.files, { desc = "Find Files" })
map("n", "<leader>sn", function() fzf.files({ cwd = vim.fn.stdpath("config") }) end, { desc = "NVIM config" })

-- search
map({ "n", "v" }, "<leader>/", fzf.blines, { desc = "Buffer Lines" })
map({ "n", "v" }, "<leader>sg", fzf.live_grep, { desc = "Grep" })
map("n", "<leader>sh", fzf.help_tags, { desc = "Help Pages" })
map("n", "<leader>sr", fzf.resume, { desc = "Resume search" })
map("n", "<leader>sp", fzf.spell_suggest, { desc = "Spelling" })
map({ "n", "v" }, "<leader>sC", fzf.grep_cword, { desc = "Grep word under cursor" })

-- LSP
map("n", "gd", fzf.lsp_definitions, { desc = "Goto Definition" })
map("n", "gD", fzf.lsp_declarations, { desc = "Goto Declaration" })
map("n", "gI", fzf.lsp_implementations, { desc = "Goto Implementation" })
map("n", "<leader>sc", fzf.lsp_references, { desc = "References" })
map("n", "<leader>sw", fzf.lsp_live_workspace_symbols, { desc = "Workspace Symbols" })
map("n", "<leader>se", fzf.diagnostics_document, { desc = "Diagnostics document" })
map("n", "<leader>sE", fzf.diagnostics_workspace, { desc = "Diagnostics workspace" })
map("n", "<leader><leader>", function()
  fzf.lsp_document_symbols({ winopts = { height = 0.5, width = 0.3, preview = { hidden = "hidden" } } })
end, { desc = "LSP Symbols (file)" })


-- OIL
require("oil").setup({
  delete_to_trash = true,
  view_options = { show_hidden = true },
  keymaps = { ["q"] = { "actions.close", mode = "n" }, },
})
vim.keymap.set("n", "<leader>oi", function() require("oil").open() end, { desc = "[O]il" })


-- -- HARPOON
-- vim.schedule(function()
--   vim.pack.add({
--     { src = "https://github.com/nvim-lua/plenary.nvim" },
--     { src = "https://github.com/ThePrimeagen/harpoon", version = "harpoon2" }
--   })
--   local harpoon = require("harpoon")
--   harpoon:setup()

--   vim.keymap.set("n", "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end,
--     { desc = "Harpoon list" })
--   vim.keymap.set("n", "<leader>ha", function() harpoon:list():add() end, { desc = "Harpoon add" })
--   vim.keymap.set("n", "<M-a>", function() harpoon:list():select(1) end, { desc = "Harpoon 1" })
--   vim.keymap.set("n", "<M-s>", function() harpoon:list():select(2) end, { desc = "Harpoon 2" })
--   vim.keymap.set("n", "<M-d>", function() harpoon:list():select(3) end, { desc = "Harpoon 3" })
--   vim.keymap.set("n", "<M-f>", function() harpoon:list():select(4) end, { desc = "Harpoon 4" })
--   vim.keymap.set("n", "<M-g>", function() harpoon:list():select(5) end, { desc = "Harpoon 5" })

--   vim.api.nvim_create_autocmd("FileType", {
--     pattern = { "harpoon" },
--     callback = function()
--       for i = 1, 9 do
--         vim.keymap.set("n", tostring(i), function() harpoon:list():select(i) end, { buffer = true })
--       end
--     end,
--   })
-- end)


-- KITTY-NAV INTEGRATION
require("kitty-navigator").setup({ keybindings = {} })
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'kitty-navigator' and kind == 'update' then
      vim.cmd("!cp navigate_kitty.py ~/.config/kitty")
      vim.cmd("!cp pass_keys.py ~/.config/kitty")
    end
  end
})


-- STATUSLINE / LUALINE
local get_linecount = function()
  -- return vim.fn.line("$") .. " lines" or ""
  local totallines = vim.fn.line("$")
  local thisline   = string.format("%" .. #tostring(totallines) .. "s", vim.fn.line(".")) -- right-aligned padded to #totallines
  local col        = string.format("%-3s", vim.fn.col("."))                               -- left-aligned padded to 3
  return thisline .. "/" .. totallines .. ":" .. col
end

local function inline_hints_status()
  local icon = "󰖷"
  if vim.lsp.inlay_hint then
    if vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }) then
      return icon
    end
  end
  return ""
end

local function codelens_status()
  local icon = "󰈈"
  -- for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
  --   if client:supports_method(vim.lsp.protocol.Methods.textDocument_codeLens) then
  --     if vim.lsp.codelens.is_enabled() then return icon end
  --   end
  -- end
  if vim.lsp.codelens.is_enabled() then return icon end
  return ""
end

local function scrollbar_widget()
  local SBAR = { "▔", "🮂", "🬂", "🮃", "▀", "▄", "▃", "🬭", "▂", "▁" }
  local winid = vim.g.statusline_winid
  if not winid or not vim.api.nvim_win_is_valid(winid) then
    winid = 0
  end
  local buf = vim.api.nvim_win_get_buf(winid)
  local cur = vim.api.nvim_win_get_cursor(winid)[1]
  local total = vim.api.nvim_buf_line_count(buf)
  if total == 0 then
    return "▔▔"
  end
  local progress = (cur - 1) / total
  local idx = math.floor(progress * (#SBAR - 1)) + 1
  local bar_char = SBAR[idx]
  return bar_char:rep(2)
end

local section_config = {
  -- +-------------------------------------------------+
  -- | A | B | C                             X | Y | Z |
  -- +-------------------------------------------------+
  lualine_a = {},
  -- lualine_a = { "mode" },
  lualine_b = { "branch", "filename" },
  lualine_c = { "diagnostics" },
  -- lualine_x = { inline_hints_status, codelens_status, "lsp_status", "encoding" },
  lualine_x = {
    { inline_hints_status, separator = "" },
    { codelens_status,     separator = "" },
    { "lsp_status",        separator = "" },
    "encoding",
  },
  lualine_y = { get_linecount, scrollbar_widget },
  lualine_z = {},
}
local tabline_config = {
  lualine_a = { { "tabs", mode = 2 } },
}
-- Make lualine sections c and x transparent when the theme is set to
-- transparent: c (and x, which uses c) copies `Normal`, so it keeps the theme
-- background when opaque and has no bg when the theme is transparent. The
-- statusline base groups are cleared by `sync_theme_bg` for the same reason.
local function lualine_theme()
  -- use the theme captured by `sync_theme_bg` before the base groups were cleared
  local theme = vim.deepcopy(lualine_base_theme or require("lualine.utils.loader").load_theme("auto"))
  local normal = require("lualine.utils.utils").extract_highlight_colors("Normal")

  if normal then
    for _, mode in pairs(theme) do
      if type(mode) == "table" and mode.c then -- x uses c; inactive.c too
        mode.c.fg = normal.fg or mode.c.fg
        mode.c.bg = normal.bg
      end
    end
  end

  return theme
end
require("lualine").setup({
  options = {
    theme = lualine_theme,
    -- globalstatus = true, -- uncomment for single bar
    section_separators = { left = '', right = '' },
    component_separators = { left = '', right = '' }
  },                                  -- single bar unfortunately only works for bottom statusbar and not winbar
  sections = section_config,
  inactive_sections = section_config, -- comment out for single bar
  -- winbar = { lualine_c = { "filename" } },
  -- inactive_winbar = { lualine_c = { "filename" } },
  tabline = tabline_config,
})
vim.schedule(function()
  -- lualine overrites showtabline to 2. Manually reset to 1 AFTER it loads
  vim.opt.showtabline = 1
end)

-- QUICKER
local quicker = require("quicker")
quicker.setup()
vim.keymap.set("n", "<leader>q", quicker.toggle, { desc = "[Q]uickfix list" })
vim.keymap.set("n", "<leader>Q", function()
  quicker.toggle({ loclist = true })
end, { desc = "Loclist" })

-- COMPLETION / BLINK
local blinkopts = {
  keymap = {
    ["<CR>"] = {
      function(cmp) -- accept THEN show signature
        local accepted = cmp.accept()
        if accepted then
          cmp.show_signature()
        end
        return accepted
      end,
      "fallback",
    },
  },
  signature = { enabled = true, window = { show_documentation = false } },
}
require("blink.cmp").setup(blinkopts)

-- -- AUTOPAIR
-- vim.schedule(function()
--   vim.pack.add({ "https://github.com/altermo/ultimate-autopair.nvim" })
--   require("ultimate-autopair").setup({
--     pair_cmap = false,
--     fastwarp = { -- its WARP not WRAP (ffs smh fr fr wtf ong)
--       map = "<C-l>",
--       rmap = "<C-h>",
--     },
--   })
-- end)

require("clasp").setup({
  pairs = { ["{"] = "}", ['"'] = '"', ["'"] = "'", ["("] = ")", ["["] = "]", ["<"] = ">" },
  keep_insert_mode = true, -- If called from insert mode, do not return to normal mode.
})
-- these can also work in normal work but wil clash with my other bindings
vim.keymap.set({ "i" }, "<c-l>", function() require("clasp").wrap('next') end)
vim.keymap.set({ "i" }, "<c-h>", function() require("clasp").wrap('prev') end)

-- LSP
require("mason").setup({})
require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",
    "clangd",
    "ty",
    "ruff",
    "zls",
    "markdown_oxide"
  }
})

-- install extra non-lsp stuff through mason directly
-- DON'T FORGET to install dependencies for cortex debug!!
-- sudo pacman -S nodejs npm openocd arm-none-eabi-gcc arm-none-eabi-gdb --needed
local registry = require("mason-registry")
registry.refresh(function()
  local ensure_installed = { "cortex-debug", "debugpy" }
  for _, pkg in ipairs(ensure_installed) do
    if not registry.is_installed(pkg) then
      registry.get_package(pkg):install()
    end
  end
end)

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("cool-lsp-attach", { clear = true }),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if not client then
      return
    end

    -- MAPPINGS
    local map_lsp = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end
    map_lsp("K", vim.lsp.buf.hover, "Hover Documentation")

    if client:supports_method("textDocument/inlayHint") then
      map_lsp("<leader>th", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        if vim.lsp.inlay_hint.is_enabled() == true then
          vim.notify("Inlay hints enabled")
        else
          vim.notify("Inlay hints disabled")
        end
      end, "[T]oggle Inlay [H]ints")
    end

    if client:supports_method("textDocument/codeLens") then
      map_lsp("<leader>tl", function()
        vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled())
        if vim.lsp.codelens.is_enabled() == true then
          vim.notify("CodeLens enabled")
        else
          vim.notify("CodeLens disabled")
        end
      end, "[T]oggle Code[L]ens")
    end

    -- format with LSP
    if client:supports_method("textDocument/formatting") then
      map_lsp("<leader>f", vim.lsp.buf.format, "Format with LSP")
    end
    -- The following two autocommands are used to highlight references of the
    -- word under your cursor when your cursor rests there for a little while.
    --    See `:help CursorHold` for information about when this is executed
    -- if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
    if client and client.server_capabilities.documentHighlightProvider then
      local hl_gr = vim.api.nvim_create_augroup('bold_hl_group', { clear = false })
      vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
        buffer = event.buf,
        group = hl_gr,
        callback = vim.lsp.buf.document_highlight,
        -- this requires some highlights to be defined check :h document_highlight
      })
      -- When you move your cursor, the highlights will be cleared
      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        buffer = event.buf,
        group = hl_gr,
        callback = vim.lsp.buf.clear_references,
      })
      -- remove autocmd when detached
      vim.api.nvim_create_autocmd('LspDetach', {
        group = hl_gr,
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds { group = 'bold_hl_group', buffer = event2.buf }
        end,
      })
    end
    vim.opt_local.fo:remove({ "r", "o" }) -- make comments not continue on newline
    -- this is here because some LSPs overwrite it
  end,
})


vim.keymap.set("n", "<leader>bb", require("dap").toggle_breakpoint, { desc = "Breakpoint toggle" })
vim.keymap.set("n", "<leader>bc", require("dap").continue, { desc = "Connect/Continue" })
vim.keymap.set("n", "<leader>bp", require("dap").pause, { desc = "Pause" })
vim.keymap.set("n", "<leader>bD", require("dap").terminate, { desc = "Terminate session" })
vim.keymap.set("n", "<leader>bi", require("dap").step_into, { desc = "Step Into" })
vim.keymap.set("n", "<leader>bo", require("dap").step_over, { desc = "Step Over" })
vim.keymap.set("n", "<leader>bO", require("dap").step_out, { desc = "Step Out" })

vim.keymap.set("n", "<leader>bt", require("dap-view").toggle, { desc = "Open/Close" })
vim.keymap.set("n", "<leader>bw", require("dap-view").add_expr, { desc = "WATCH" })
vim.keymap.set("n", "<leader>bk", require("dap-view").hover, { desc = "Hover" })
vim.keymap.set("n", "<leader>bv", require("dap-view").virtual_text_toggle, { desc = "Virtual text toggle" })

-- Change breakpoint icons
vim.api.nvim_set_hl(0, 'DapBreak', { fg = '#e51400' })
vim.api.nvim_set_hl(0, 'DapStop', { fg = '#ffcc00' })
local breakpoint_icons = vim.g.have_nerd_font
    and { Breakpoint = '', BreakpointCondition = '', BreakpointRejected = '', LogPoint = '', Stopped = '' }
    or { Breakpoint = '●', BreakpointCondition = '⊜', BreakpointRejected = '⊘', LogPoint = '◆', Stopped = '⭔' }
for type, icon in pairs(breakpoint_icons) do
  local tp = 'Dap' .. type
  local hl = (type == 'Stopped') and 'DapStop' or 'DapBreak'
  vim.fn.sign_define(tp, { text = icon, texthl = hl, numhl = hl })
end

require("dap-python").setup("uv")
require('dap-cortex-debug').setup()

require("dap-view").setup({ winbar = { sections = { "watches", "scopes", "exceptions", "breakpoints", "threads", "repl", "disassembly", }, } })
require("dap-disasm").setup({})

-- MISC / asm
require("asm").setup() -- i already have dap-disasm though lmao

-- DIFF / GIT
local codediff = require("codediff")
codediff.setup({ explorer = { view_mode = "tree" } })
vim.keymap.set("n", "<Leader>gdo", "<cmd>CodeDiff<CR>", { desc = "Current changes" })
vim.keymap.set("n", "<Leader>gdh", "<cmd>CodeDiff history <CR>", { desc = "Commits history" })
vim.keymap.set("n", "<Leader>gdf", "<cmd>CodeDiff history %<CR>", { desc = "THIS Files History" })

-- DIFFBANDIT
require("diffbandit").setup({
  navigation = {
    document_keys = { top = "<nop>", bottom = "<nop>" },
    snap_key = "]s",
  },
  git = { panel = { keys = { focus_panel = "<nop>", focus_commit = "<nop>" } } },
  merge = {
    result_initial_content = "base",
    auto_apply_non_conflicting = false,
    resolve_on_write = true,
    line_endings = { warn = true, },
    keys = {
      next_conflict = "]c",
      prev_conflict = "[c",
      accept_local = ">>",
      accept_remote = "<<",
      accept_both = "gb",
      apply_non_conflicting = "gA",
      focus_panel = "<nop>",
      snap = "]s",
      toggle_panel = "gzp", -- slop shit
      toggle_local = "<nop>",
      toggle_remote = "<nop>",
      show_all = "<nop>",
      close = "q",
    },
  },
  actions = { keys = { toggle_stage = "<C-s>" } }
}
)

local neogit = require("neogit")
neogit.setup({})
vim.keymap.set("n", "<leader>gg", neogit.open, { desc = "NEOGIT" })


-- MARKDOWN / render-markdown
require("render-markdown").setup({
  restart_highlighter = false,
  completions = { lsp = { enabled = true } },
  bullet = { left_pad = 1, right_pad = 1, icons = { '◆', '◇' } },
  file_types = { "markdown", "codecompanion" },
})

-- MISC / early retirement
require("early-retirement").setup({})

-- MISC / dropbar
vim.api.nvim_set_hl(0, "WinBar", { bg = nil })
vim.api.nvim_set_hl(0, "WinBarNC", { bg = nil })
require("dropbar").setup({})
local dropbar_api = require('dropbar.api')
vim.keymap.set('n', '<Leader>;', dropbar_api.pick, { desc = 'Pick symbols in winbar' })

-- MISC / CSV
local csv_group = vim.api.nvim_create_augroup("CSVGroup", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  pattern = "csv",
  group = csv_group,
  desc = "Enable CSV stuff",
  callback = function(_)
    local key = "<leader>f"
    require('csvview').setup()
    vim.schedule(function() vim.notify("Press " .. key .. " to format", vim.log.levels.INFO) end)
    vim.keymap.set({ "v", "n" }, key, function() require("csvview").toggle() end,
      { desc = "Toggle CSV format", buffer = true })
  end
})

-- Silence normal mode undo and redo messages (until shortmess can do that)
vim.keymap.set("n", "u", ":silent undo<CR>", { silent = true })
vim.keymap.set("n", "<C-r>", ":silent redo<CR>", { silent = true })

-- LANGMAPPER should be last
require("langmapper").setup({})
require("langmapper").automapping({ buffer = false })
