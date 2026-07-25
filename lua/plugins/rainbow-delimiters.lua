local M = {
    "HiPhish/rainbow-delimiters.nvim",
    commit = "a798325b7f36acc62741d1029930a7b96d4dd4bf",
    event = "BufWinEnter",
}

function M.config()
    local rainbow = {
        "RainbowDelimiter1",
        "RainbowDelimiter2",
        "RainbowDelimiter3",
        "RainbowDelimiter4",
        "RainbowDelimiter5",
        "RainbowDelimiter6",
        "RainbowDelimiter7",
    }

    vim.g.rainbow_delimiters = { highlight = rainbow }
end

return M
