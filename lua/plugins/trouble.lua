local M = {
    "folke/trouble.nvim",
    commit = "bd67efe408d4816e25e8491cc5ad4088e708a69a",
    opts = {}, -- for default options, refer to the configuration section for custom setup.
    cmd = "Trouble",
    dependencies = {
        {
            "nvim-tree/nvim-web-devicons",
        },
    },
    keys = {
        {
            "<leader>tt",
            "<cmd>Trouble diagnostics toggle<cr>",
            desc = "Diagnostics (Trouble)",
        },
        {
            "<leader>to",
            "<cmd>Trouble symbols toggle<cr>",
            desc = "Symbols (Trouble)",
        },
        {
            "<leader>tr",
            "<cmd>Trouble lsp toggle<cr>",
            desc = "LSP Definitions / references / ... (Trouble)",
        },
        {
            "<leader>xL",
            "<cmd>Trouble loclist toggle<cr>",
            desc = "Location List (Trouble)",
        },
        {
            "<leader>xQ",
            "<cmd>Trouble qflist toggle<cr>",
            desc = "Quickfix List (Trouble)",
        },
    },
}

function M.config()
    require("trouble").setup({
        modes = {
            symbols = {
                focus = true,
                win = {
                    position = "right",
                    border = "single",
                    size = 0.30,
                },
            },
            diagnostics = {
                focus = true,
                win = {
                    position = "bottom",
                    border = "single",
                    size = 0.30,
                },
            },
            lsp = {
                focus = true,
                win = {
                    position = "right",
                    border = "single",
                    size = 0.30,
                },
            },
        },
    })
end

return M
