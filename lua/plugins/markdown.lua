return {
    {
        "iamcco/markdown-preview.nvim",
        commit = "a923f5fc5ba36a3b17e289dc35dc17f66d0548ee",
        event = "BufReadPost",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        build = "cd app && npm install",
        init = function()
            vim.g.mkdp_filetypes = { "markdown" }
        end,
        ft = { "markdown" },
        config = function()
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "markdown",
                callback = function(args)
                    vim.keymap.set(
                        "n",
                        "<leader>mm",
                        ":MarkdownPreviewToggle<CR>",
                        { buffer = args.buf, desc = "Toggle Markdown Preview" }
                    )
                end,
            })
        end,
    },
    {
        "MeanderingProgrammer/render-markdown.nvim",
        commit = "f422cb5c6855f150e2ddcfaf44e7157b98b34f6a",
        event = "BufReadPost",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {
            render_modes = { "n", "c", "t" },
        },
        config = function()
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "markdown",
                callback = function(args)
                    vim.keymap.set(
                        "n",
                        "<leader>mr",
                        ":RenderMarkdown toggle<CR>",
                        { buffer = args.buf, desc = "Toggle render markdown" }
                    )
                end,
            })
        end,
    },
    {
        "brianhuster/live-preview.nvim",
        commit = "a30e54e51e7480d7060c8c8185f2a963ad3518b4",
        event = "BufReadPost",
        dependencies = {
            "ibhagwan/fzf-lua",
        },
        config = function()
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "markdown",
                callback = function(args)
                    vim.keymap.set(
                        "n",
                        "<leader>mls",
                        ":LivePreview start<CR>",
                        { buffer = args.buf, desc = "Start live preview" }
                    )
                    vim.keymap.set(
                        "n",
                        "<leader>mlc",
                        ":LivePreview close<CR>",
                        { buffer = args.buf, desc = "Stop live preview" }
                    )
                end,
            })
        end,
    },
}
