local map = vim.keymap.set

local opts = { noremap = true, silent = true }

-- =========================================================
-- General
-- =========================================================

map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)

map("n", "<leader>w", "<cmd>write<CR>", {
    desc = "Save file",
})

map("n", "<leader>q", "<cmd>quit<CR>", {
    desc = "Quit window",
})

map("n", "<leader>Q", "<cmd>qa<CR>", {
    desc = "Quit all",
})

map("n", "<leader>h", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlight",
})

-- =========================================================
-- Window navigation
-- =========================================================

map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- =========================================================
-- Window management
-- =========================================================

map("n", "<leader>sv", "<cmd>vsplit<CR>", {
    desc = "Split vertically",
})

map("n", "<leader>sh", "<cmd>split<CR>", {
    desc = "Split horizontally",
})

map("n", "<leader>se", "<C-w>=", {
    desc = "Equalize splits",
})

map("n", "<leader>sx", "<cmd>close<CR>", {
    desc = "Close split",
})

-- =========================================================
-- Buffer navigation
-- =========================================================

map("n", "<S-l>", "<cmd>bnext<CR>", {
    desc = "Next buffer",
})

map("n", "<S-h>", "<cmd>bprevious<CR>", {
    desc = "Previous buffer",
})

map("n", "<leader>bd", "<cmd>bdelete<CR>", {
    desc = "Delete buffer",
})

-- =========================================================
-- Better movement
-- =========================================================

map("n", "n", "nzzzv", opts)
map("n", "N", "Nzzzv", opts)

map("n", "<C-d>", "<C-d>zz", opts)
map("n", "<C-u>", "<C-u>zz", opts)

-- =========================================================
-- Move selected lines
-- =========================================================

map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

-- =========================================================
-- Terminal
-- =========================================================

map("n", "<leader>tt", function()
    vim.cmd("botright 15split | terminal")
end, {
    desc = "Open terminal",
})

map("t", "<Esc>", "<C-\\><C-n>", {
    desc = "Exit terminal mode",
})

-- =========================================================
-- Diagnostics (native LSP)
-- =========================================================

-- Show diagnostic details
map("n", "<leader>e", vim.diagnostic.open_float, {
    desc = "Show diagnostic details",
})

-- Previous diagnostic
map("n", "[d", vim.diagnostic.goto_prev, {
    desc = "Previous diagnostic",
})

-- Next diagnostic
map("n", "]d", vim.diagnostic.goto_next, {
    desc = "Next diagnostic",
})

-- Diagnostics list (Location List)
map("n", "<leader>xx", vim.diagnostic.setloclist, {
    desc = "Diagnostics location list",
})

-- Diagnostics list (Quickfix)
map("n", "<leader>qf", vim.diagnostic.setqflist, {
    desc = "Diagnostics quickfix list",
})

