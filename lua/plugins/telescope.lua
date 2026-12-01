return {
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",

        cmd = "Telescope",

        dependencies = {
            "nvim-lua/plenary.nvim",
        },

        keys = {
            {
                "<leader>ff",
                "<cmd>Telescope find_files<cr>",
                desc = "Find files",
            },
            {
                "<leader>fg",
                "<cmd>Telescope live_grep<cr>",
                desc = "Live grep",
            },
            {
                "<leader>fb",
                "<cmd>Telescope buffers<cr>",
                desc = "Find buffers",
            },
            {
                "<leader>fh",
                "<cmd>Telescope help_tags<cr>",
                desc = "Help tags",
            },
            {
                "<leader>fr",
                "<cmd>Telescope oldfiles<cr>",
                desc = "Recent files",
            },
        },

        opts = {
            defaults = {
                sorting_strategy = "ascending",

                layout_config = {
                    horizontal = {
                        prompt_position = "top",
                        preview_width = 0.55,
                    },
                },

                layout_strategy = "horizontal",

                file_ignore_patterns = {
                    "node_modules/",
                    "vendor/",
                    ".git/",
                },
            },
        },
    },
}
