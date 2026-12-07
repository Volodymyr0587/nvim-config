local opt = vim.opt

-- =========================================================
-- Swap files
-- =========================================================

local swap_dir = vim.fn.stdpath("state") .. "/swap"

vim.fn.mkdir(swap_dir, "p")

opt.swapfile = true
opt.directory = swap_dir .. "//"

-- =========================================================
-- General
-- =========================================================

opt.encoding = "utf-8"
opt.fileencoding = "utf-8"
opt.fileformat = "unix"
opt.mouse = "a"

opt.hidden = true
opt.confirm = true

-- Persistent undo history.
local undo_dir = vim.fn.stdpath("state") .. "/undo"

vim.fn.mkdir(undo_dir, "p")

opt.undofile = true
opt.undodir = undo_dir

-- =========================================================
-- Interface
-- =========================================================

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true

opt.showmode = false
opt.showcmd = true
opt.laststatus = 3

opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false

opt.pumheight = 10
opt.splitright = true
opt.splitbelow = true

-- =========================================================
-- Indentation
-- =========================================================

opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.smartindent = true
opt.breakindent = true

-- =========================================================
-- Search
-- =========================================================

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- =========================================================
-- Completion
-- =========================================================

opt.completeopt = { "menu", "menuone", "noselect" }

-- =========================================================
-- Editing
-- =========================================================

opt.backspace = { "indent", "eol", "start" }
opt.clipboard = "unnamedplus"

opt.backup = false
opt.writebackup = true

-- =========================================================
-- Performance
-- =========================================================

opt.updatetime = 250
opt.timeoutlen = 400
opt.redrawtime = 10000

-- =========================================================
-- File handling
-- =========================================================

opt.autoread = true
opt.autowrite = false

-- =========================================================
-- Folds
-- =========================================================

opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true
opt.foldmethod = "indent"

-- =========================================================
-- Splits
-- =========================================================

opt.splitkeep = "screen"
