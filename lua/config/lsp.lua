-- LSP diagnostics configuration.
vim.diagnostic.config({
    virtual_text = {
        spacing = 2,
        source = "if_many",
    },

    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,

    float = {
        border = "rounded",
        source = true,
    },
})

-- LSP keymaps.
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig", {
        clear = true,
    }),

    callback = function(event)
        local opts = { buffer = event.buf, silent = true }

        -- Navigation.
        vim.keymap.set("n", "gd", vim.lsp.buf.definition,
            vim.tbl_extend("force", opts, {
                desc = "Go to definition",
            })
        )

        vim.keymap.set("n", "gr", vim.lsp.buf.references,
            vim.tbl_extend("force", opts, {
                desc = "Find references",
            })
        )

        -- Documentation.
        vim.keymap.set("n", "K", vim.lsp.buf.hover,
            vim.tbl_extend("force", opts, {
                desc = "Hover documentation",
            })
        )

        -- Refactoring.
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename,
            vim.tbl_extend("force", opts, {
                desc = "Rename symbol",
            })
        )

        vim.keymap.set({ "n", "v" }, "<leader>ca",
            vim.lsp.buf.code_action,
            vim.tbl_extend("force", opts, {
                desc = "Code action",
            })
        )

        -- Diagnostics.
        vim.keymap.set("n", "gl", vim.diagnostic.open_float,
            vim.tbl_extend("force", opts, {
                desc = "Show line diagnostics",
            })
        )
    end,
})
