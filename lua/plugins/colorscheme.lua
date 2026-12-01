return {
    {
        "folke/tokyonight.nvim",

        lazy = false,
        priority = 1000,

        opts = {
            style = "night",
            light_style = "day",

            transparent = false,
            terminal_colors = true,

            styles = {
                comments = { italic = true },
                keywords = { italic = true },
                sidebars = "dark",
                floats = "dark",
            },

            dim_inactive = false,
            lualine_bold = false,
        },

        config = function(_, opts)
            require("tokyonight").setup(opts)
            vim.cmd.colorscheme("tokyonight")
        end,
    },
}

