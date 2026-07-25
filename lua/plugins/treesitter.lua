local M = {
    "nvim-treesitter/nvim-treesitter",
    -- commit = "42fc28ba918343ebfd5565147a42a26580579482",
    commit = "cf12346a3414fa1b06af75c79faebe7f76df080a", -- Mar 20 2026
    branch = "master",
    lazy = false,
    build = ":TSUpdate",
    dependencies = {
        {
            "JoosepAlviste/nvim-ts-context-commentstring",
            commit = "6141a40173c6efa98242dc951ed4b6f892c97027",
            event = "VeryLazy",
        },
        {
            "nvim-treesitter/nvim-treesitter-textobjects",
            -- commit = "bd103502252027434ec42f628d2dbf54821d4ce6",
            commit = "93d60a475f0b08a8eceb99255863977d3a25f310", -- Mar 20 2026
            lazy = true,
        },
    },
}

function M.config()
    require("nvim-treesitter.configs").setup({
        ensure_installed = { "python", "c", "cpp", "rust", "bash", "lua", "toml", "yaml" },
        sync_install = false,
        auto_install = true,

        highlight = {
            enable = true,
        },
        autopairs = {
            enable = true,
        },
        indent = {
            enable = true,
        },
        incremental_selection = {
            enable = true,
            keymaps = {
                init_selection = "<Enter>",
                node_incremental = "<Enter>",
                scope_incremental = "<S-<Enter>>",
                node_decremental = "<Backspace>",
            },
        },
    })

    require("ts_context_commentstring").setup({
        enable = true,
        enable_autocmd = false,
    })

    require("nvim-treesitter-textobjects").setup({
        select = {
            -- Automatically jump forward to textobj, similar to targets.vim
            lookahead = true,
            -- You can choose the select mode (default is charwise 'v')
            --
            -- Can also be a function which gets passed a table with the keys
            -- * query_string: eg '@function.inner'
            -- * method: eg 'v' or 'o'
            -- and should return the mode ('v', 'V', or '<c-v>') or a table
            -- mapping query_strings to modes.
            -- selection_modes = {
            -- 	["@parameter.outer"] = "v", -- charwise
            -- 	["@function.outer"] = "V", -- linewise
            -- 	-- ['@class.outer'] = '<c-v>', -- blockwise
            -- },
            -- If you set this to `true` (default is `false`) then any textobject is
            -- extended to include preceding or succeeding whitespace. Succeeding
            -- whitespace has priority in order to act similarly to eg the built-in
            -- `ap`.
            --
            -- Can also be a function which gets passed a table with the keys
            -- * query_string: eg '@function.inner'
            -- * selection_mode: eg 'v'
            -- and should return true of false
            include_surrounding_whitespace = false,
        },
        move = {
            -- whether to set jumps in the jumplist
            set_jumps = true,
        },
    })

    -- textobject selections (va* or vi*) are handled by mini.ai
    -- - a and i selections for scope (currently by snacks.scope)
    -- - jump to top and bottom of current scope (currently by snacks.scope)

    -- vim.keymap.set({ "x", "o" }, "aa", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@parameter.outer", "textobjects")
    -- end)
    -- vim.keymap.set({ "x", "o" }, "ia", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@parameter.inner", "textobjects")
    -- end)
    --
    -- vim.keymap.set({ "x", "o" }, "ai", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@conditional.outer", "textobjects")
    -- end)
    -- vim.keymap.set({ "x", "o" }, "ii", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@conditional.inner", "textobjects")
    -- end)
    --
    -- vim.keymap.set({ "x", "o" }, "al", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@loop.outer", "textobjects")
    -- end)
    -- vim.keymap.set({ "x", "o" }, "il", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@loop.inner", "textobjects")
    -- end)
    --
    -- vim.keymap.set({ "x", "o" }, "af", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@call.outer", "textobjects")
    -- end)
    -- vim.keymap.set({ "x", "o" }, "if", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@call.inner", "textobjects")
    -- end)
    --
    -- vim.keymap.set({ "x", "o" }, "am", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
    -- end)
    -- vim.keymap.set({ "x", "o" }, "im", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
    -- end)
    --
    -- vim.keymap.set({ "x", "o" }, "ac", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
    -- end)
    -- vim.keymap.set({ "x", "o" }, "ic", function()
    -- 	require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
    -- end)

    vim.keymap.set({ "x", "o" }, "az", function()
        require("nvim-treesitter-textobjects.select").select_textobject("@local.scope", "locals")
    end)
    vim.keymap.set({ "x", "o" }, "iz", function()
        require("nvim-treesitter-textobjects.select").select_textobject("@local.scope", "locals")
    end)

    -- swapping
    vim.keymap.set("n", "]ea", function()
        require("nvim-treesitter-textobjects.swap").swap_next("@parameter.inner")
    end)
    vim.keymap.set("n", "]em", function()
        require("nvim-treesitter-textobjects.swap").swap_next("@function.outer")
    end)

    vim.keymap.set("n", "[ea", function()
        require("nvim-treesitter-textobjects.swap").swap_previous("@parameter.inner")
    end)
    vim.keymap.set("n", "[em", function()
        require("nvim-treesitter-textobjects.swap").swap_previous("@function.outer")
    end)

    -- moving

    -- goto_next_start
    vim.keymap.set({ "n", "x", "o" }, "]f", function()
        require("nvim-treesitter-textobjects.move").goto_next_start("@call.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]a", function()
        require("nvim-treesitter-textobjects.move").goto_next_start("parameter.inner", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]m", function()
        require("nvim-treesitter-textobjects.move").goto_next_start("function.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]c", function()
        require("nvim-treesitter-textobjects.move").goto_next_start("class.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]i", function()
        require("nvim-treesitter-textobjects.move").goto_next_start("conditional.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]l", function()
        require("nvim-treesitter-textobjects.move").goto_next_start("loop.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]z", function()
        require("nvim-treesitter-textobjects.move").goto_next_start("@local.scope", "locals")
    end)

    -- goto_next_end
    vim.keymap.set({ "n", "x", "o" }, "]F", function()
        require("nvim-treesitter-textobjects.move").goto_next_end("@call.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]A", function()
        require("nvim-treesitter-textobjects.move").goto_next_end("parameter.inner", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]M", function()
        require("nvim-treesitter-textobjects.move").goto_next_end("function.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]C", function()
        require("nvim-treesitter-textobjects.move").goto_next_end("class.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]I", function()
        require("nvim-treesitter-textobjects.move").goto_next_end("conditional.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]L", function()
        require("nvim-treesitter-textobjects.move").goto_next_end("loop.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "]Z", function()
        require("nvim-treesitter-textobjects.move").goto_next_end("@local.scope", "locals")
    end)

    -- goto_previous_start
    vim.keymap.set({ "n", "x", "o" }, "[f", function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("@call.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[a", function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("parameter.inner", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[m", function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("function.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[c", function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("class.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[i", function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("conditional.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[l", function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("loop.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[z", function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("@local.scope", "locals")
    end)

    -- goto_previous_end
    vim.keymap.set({ "n", "x", "o" }, "[F", function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("@call.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[A", function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("parameter.inner", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[M", function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("function.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[C", function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("class.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[I", function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("conditional.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[L", function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("loop.outer", "textobjects")
    end)
    vim.keymap.set({ "n", "x", "o" }, "[Z", function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("@local.scope", "locals")
    end)

    local ts_repeat_move = require("nvim-treesitter-textobjects.repeatable_move")

    -- vim way: ; goes to the direction you were moving.
    vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat_move.repeat_last_move, { desc = "treesitter.textobjects: repeat last move", silent = false })
    vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat_move.repeat_last_move_opposite, { desc = "treesitter.textobjects: repeat opposite of last move", silent = false })

end

return M
