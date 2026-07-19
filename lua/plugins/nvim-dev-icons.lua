local M = {
    "nvim-tree/nvim-web-devicons",
    commit = "dad71387de386a946b123079d0e53f23028f3abd",
}

function M.config()
    require("nvim-web-devicons").setup {
        override = {
            zsh = {
                icon = "",
                color = "#428850",
                cterm_color = "65",
                name = "Zsh",
            },
        },
        color_icons = true,
        default = true,
    }
end

return M
