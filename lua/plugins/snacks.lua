local M = {
    "folke/snacks.nvim",
    commit = "fe7cfe9800a182274d0f868a74b7263b8c0c020b",
    priority = 1000,
    lazy = false,
    keys = {
        vim.keymap.set({ "n", "v" }, "<leader>es", function()
            Snacks.explorer()
        end, { desc = "snacks: open explorer", silent = false }),
    },
    opts = {
        input = { enabled = true },
        notifier = { enabled = true },
        notify = { enabled = true },

        styles = {
            notification = {
                wo = { wrap = true },
            },
        },

        explorer = {
            enabled = false,
            auto_close = true,
            -- replace_netrw = true,
            trash = true,
            git_status = true,
            diagnostics = true,
        },
        picker = {
            sources = {
                explorer = {
                    enabled = false,
                    auto_close = true,
                    -- replace_netrw = true,
                    trash = true,
                    git_status = true,
                    diagnostics = true,
                },
            },
        },
        scope = {
            enabled = true,
            keys = {
                ---@type table<string, snacks.scope.TextObject|{desc?:string}|false>
                textobject = {
                    is = {
                        min_size = 2, -- minimum size of the scope
                        edge = false, -- inner scope
                        cursor = false,
                        treesitter = { blocks = { enabled = false } },
                        desc = "inner scope",
                    },
                    as = {
                        cursor = false,
                        min_size = 2, -- minimum size of the scope
                        treesitter = { blocks = { enabled = false } },
                        desc = "full scope",
                    },
                    ii = { },
                    ai = { },
                },
                ---@type table<string, snacks.scope.Jump|{desc?:string}|false>
                jump = {
                    ["[s"] = {
                        min_size = 1, -- allow single line scopes
                        bottom = false,
                        cursor = false,
                        edge = true,
                        treesitter = { blocks = { enabled = false } },
                        desc = "jump to top edge of scope",
                    },
                    ["]s"] = {
                        min_size = 1, -- allow single line scopes
                        bottom = true,
                        cursor = false,
                        edge = true,
                        treesitter = { blocks = { enabled = false } },
                        desc = "jump to bottom edge of scope",
                    },
                    ["[i"] = { },
                    ["]i"] = { },
                },
            },
        },
        ---@class snacks.indent.Config
        ---@field enabled? boolean
        indent = {
            indent = {
                priority = 1,
                enabled = true, -- enable indent guides
                -- char = "│",
                char = "▏",
                -- char = "▕"
                only_scope = false, -- only show indent guides of the scope
                only_current = false, -- only show indent guides in the current window
                -- hl = "SnacksIndent", ---@type string|string[] hl groups for indent guides
                -- can be a list of hl groups to cycle through
                hl = {
                    "SnacksIndent1",
                    "SnacksIndent2",
                    "SnacksIndent3",
                    "SnacksIndent4",
                    "SnacksIndent5",
                    "SnacksIndent6",
                    "SnacksIndent7",
                },
            },
            -- animate scopes. Enabled by default for Neovim >= 0.10
            -- Works on older versions but has to trigger redraws during animation.
            ---@class snacks.indent.animate: snacks.animate.Config
            ---@field enabled? boolean
            --- * out: animate outwards from the cursor
            --- * up: animate upwards from the cursor
            --- * down: animate downwards from the cursor
            --- * up_down: animate up or down based on the cursor position
            ---@field style? "out"|"up_down"|"down"|"up"
            animate = {
                enabled = vim.fn.has("nvim-0.10") == 1,
                style = "out",
                easing = "linear",
                duration = {
                    step = 20, -- ms per step
                    total = 250, -- maximum duration
                },
            },
            ---@class snacks.indent.Scope.Config: snacks.scope.Config
            scope = {
                enabled = true, -- enable highlighting the current scope
                priority = 200,
                -- char = "│",
                char = "▏",
                underline = false, -- underline the start of the scope
                only_current = false, -- only show scope in the current window
                hl = "SnacksIndentScope", ---@type string|string[] hl group for scopes
            },
            chunk = {
                -- when enabled, scopes will be rendered as chunks, except for the
                -- top-level scope which will be rendered as a scope.
                enabled = true,
                -- only show chunk scopes in the current window
                only_current = false,
                priority = 200,
                hl = "SnacksIndentChunk", ---@type string|string[] hl group for chunk scopes
                char = {
                    -- corner_top = "┌",
                    -- corner_bottom = "└",
                    corner_top = "╭",
                    corner_bottom = "╰",
                    horizontal = "─⃗⃗",
                    vertical = "│",
                    -- arrow = "➤",
                    arrow = "▶",
                },
            },
            -- filter for buffers to enable indent guides
            ---@param buf number
            ---@param win number
            filter = function(buf, win)
                return vim.g.snacks_indent ~= false and vim.b[buf].snacks_indent ~= false and vim.bo[buf].buftype == ""
            end,
        },
    },
}

return M
