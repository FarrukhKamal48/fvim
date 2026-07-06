local M = {
    "numToStr/Comment.nvim",
    dependencies = {
        {
            "JoosepAlviste/nvim-ts-context-commentstring",
        },
    },
}

function M.config()
    local keymap = vim.keymap.set

    keymap("n", "<leader>c", "<cmd>lua require('Comment.api').toggle.linewise.current()<CR>", {desc = "toggle comment", silent = false})
    keymap("x", "<leader>c", "<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>", {desc = "toggle comment", silent = false})
end

return M
