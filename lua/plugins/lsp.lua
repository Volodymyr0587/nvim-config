return {
    {
        "mason-org/mason-lspconfig.nvim",

        lazy = false,

        dependencies = {
            {
                "mason-org/mason.nvim",
                opts = {},
            },
            "neovim/nvim-lspconfig",
            "hrsh7th/cmp-nvim-lsp",
        },

        config = function()
            require("mason").setup()

            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        runtime = {
                            version = "LuaJIT",
                        },

                        diagnostics = {
                            globals = { "vim" },
                        },

                        workspace = {
                            checkThirdParty = false,
                        },

                        telemetry = {
                            enable = false,
                        },
                    },
                },
            })

            require("mason-lspconfig").setup({
                ensure_installed = {
                    "intelephense",
                    "ts_ls",
                    "bashls",
                    "html",
                    "cssls",
                    "tailwindcss",
                    "lua_ls",
                    "jsonls",
                    "yamlls",
                },

                automatic_enable = true,
            })
        end,
    },
}
