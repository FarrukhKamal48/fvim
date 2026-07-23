return {
    "ibhagwan/fzf-lua",
    commit = "774150bc05f774af1df614f55d156b3318c6decd",
    lazy = false,
    cmd = "FzfLua",
    dependencies = { "nvim-tree/nvim-web-devicons" },

    keys = {
        -- All simple mappings are converted to command strings.
        -- This is more efficient and allows lazy.nvim to use them as triggers.
        { "<leader>ff", function () require("fzf-lua").files() end, desc = "fzf-lua: Find Files" },
        { "<leader>fd", function () require("fzf-lua").live_grep() end, desc = "fzf-lua: Live Grep" },
        { "<leader><leader>", function() require("fzf-lua").buffers() end, desc = "fzf-lua: Find Buffers" },
        { "<leader>fe", function () require("fzf-lua").diagnostics_workspace() end, desc = "fzf-lua: Find Diagnostics" },
        { "<leader>fk", function () require("fzf-lua").keymaps() end, desc = "fzf-lua: Find Keymaps" },
        { "<leader>fj", function () require("fzf-lua").jumps() end, desc = "fzf-lua: Find Keymaps" },
        { "<leader>fg", function () require("fzf-lua").global() end, desc = "fzf-lua: Global Picker" },
        -- Find in Config
        {
            "<leader>fc",
            function()
                require("fzf-lua").files({ cwd = vim.fn.stdpath("config") })
            end,
            desc = "fzf-lua: Find in Config",
        },
        { "<leader>/", function () require("fzf-lua").lgrep_curbuf() end, desc = "fzf-lua: Grep Current Buffer" },

        { "<leader>fh", function () require("fzf-lua").help_tags() end, desc = "fzf-lua: Find Help" },
        { "<leader>fb", function () require("fzf-lua").builtin() end, desc = "fzf-lua: Find Builtin" },
        { "<leader>fw", function () require("fzf-lua").grep_cword() end, desc = "fzf-lua: Find Word" },
        { "<leader>fW", function () require("fzf-lua").grep_cWORD() end, desc = "fzf-lua: Find WORD" },
        { "<leader>fr", function () require("fzf-lua").resume() end, desc = "fzf-lua: Resume FZF" },
        { "<leader>fo", function () require("fzf-lua").oldfiles() end, desc = "fzf-lua: Find Old Files" },

    },
}

