-- =========================================================
-- Neovim Custom Configuration
-- Ubuntu 26.04 | Neovim 0.11.6
-- PHP 8.5 | Node.js 26 | Composer
-- =========================================================

-- Disable built-in compatibility with Vi.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load core configuration.
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lsp")
-- Plugin manager.
require("config.lazy")
