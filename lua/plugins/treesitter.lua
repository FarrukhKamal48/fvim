return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    dependencies = {
        {
            "JoosepAlviste/nvim-ts-context-commentstring",
            opts = {
                enable = true,
                enable_autocmd = false,
            },
        },
    },
    opts = {
        ensure_installed = { "python", "c", "cpp", "rust", "bash", "lua", "toml", "yaml" },
        sync_install = false,
        auto_install = true,
        highlight = {
            enable = true,
        },
        autopairs = {
            enable = true,
        },
    },
}
