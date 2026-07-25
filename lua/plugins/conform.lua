local M = {
    "stevearc/conform.nvim",
    commit = "619363c30309d29ffa631e67c8183f2a72caa373",
    event = "BufReadPost",
    opts = {},
}

function M.config()
    require("conform").setup({
        -- format_on_save = {
        -- 	timeout_ms = 5000,
        -- 	lsp_format = "fallback",
        -- },
        formatters_by_ft = {
            c = { "clang-format" },
            cpp = { "clang-format" },
            rust = { "rustfmt" },
            lua = { "stylua" },
        },
        formatters = {
            ["clang-format"] = {
                prepend_args = { "-style=file", "-fallback-style=LLVM" },
            },
        },
        default_format_opts = {
            lsp_format = "fallback",
        },
    })

    vim.keymap.set({ "n", "v" }, "<leader>fp", function()
        require("conform").format({ bufnr = 0 })
    end, { desc = "conform: format current buffer", silent = false })
end

return M
