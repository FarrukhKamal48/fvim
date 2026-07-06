return {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",

    dependencies = { "nvim-tree/nvim-web-devicons" },

    setup = {
        winopts = {
            preview = {
                vertical       = "down:20%",      -- up|down:size
                horizontal     = "right:20%",     -- right|left:size
            },
        },
    },
    keys = {
        -- All simple mappings are converted to command strings.
        -- This is more efficient and allows lazy.nvim to use them as triggers.
        { "<leader>ff", "<cmd>FzfLua files<CR>", desc = "Find Files" },
        { "<leader>fg", "<cmd>FzfLua live_grep<CR>", desc = "Live Grep" },
        { "<leader>fh", "<cmd>FzfLua helptags<CR>", desc = "Find Help" },
        { "<leader>fk", "<cmd>FzfLua keymaps<CR>", desc = "Find Keymaps" },
        { "<leader>fb", "<cmd>FzfLua builtin<CR>", desc = "Find Builtin" },
        { "<leader>fw", "<cmd>FzfLua grep_cword<CR>", desc = "Find Word" },
        { "<leader>fW", "<cmd>FzfLua grep_cWORD<CR>", desc = "Find WORD" },
        { "<leader>fd", "<cmd>FzfLua diagnostics_document<CR>", desc = "Find Diagnostics" },
        { "<leader>fr", "<cmd>FzfLua resume<CR>", desc = "Resume FZF" },
        { "<leader>fo", "<cmd>FzfLua oldfiles<CR>", desc = "Find Old Files" },
        { "<leader><leader>", "<cmd>FzfLua buffers<CR>", desc = "Find Buffers" },
        { "<leader>/", "<cmd>FzfLua lgrep_curbuf<CR>", desc = "Grep Current Buffer" },
        -- Find in Config
        {
            "<leader>fc",
            function()
                require("fzf-lua").files({ cwd = vim.fn.stdpath("config") })
            end,
            desc = "Find in Config",
        },

    },
}

