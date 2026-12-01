local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Bootstrap lazy.nvim if not installed.
if not vim.uv.fs_stat(lazypath) then
    local clone = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })

    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            {
                "Failed to clone lazy.nvim:\n" .. clone,
                "ErrorMsg",
            },
        }, true, {})

        return
    end
end

vim.opt.rtp:prepend(lazypath)

-- Plugin manager setup.
require("lazy").setup("plugins", {
    defaults = {
        lazy = true,
    },

    rocks = {
        enabled = false,
    },

    install = {
        colorscheme = { "tokyonight", "habamax" },
    },

    checker = {
        enabled = false,
    },

    change_detection = {
        enabled = true,
        notify = false,
    },

    performance = {
        rtp = {
            -- Preserve the system runtimepath.
            -- Required for Ubuntu system Tree-sitter parsers.
            reset = false,

              disabled_plugins = {
                "gzip",
                "matchit",
                "matchparen",
                "tarPlugin",
                "tohtml",
                "tutor",
                "zipPlugin",
            },
        },
    }, 
})
