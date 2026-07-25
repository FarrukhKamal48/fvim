local M = {
    "nvim-mini/mini.nvim",
    commit = "9459d7f41ae77d909579dab0aea2bdd3210fac9f",
    priority = 1000,
    lazy = false,
    version = false,
}

local keymap = vim.keymap.set

local function mini_files_setup()
    require("mini.files").setup({
        -- Customization of shown content
        content = {
            -- Predicate for which file system entries to show
            filter = nil,
            -- Highlight group to use for a file system entry
            highlight = nil,
            -- Prefix text and highlight to show to the left of file system entry
            prefix = nil,
            -- Order in which to show file system entries
            sort = nil,
        },

        -- Module mappings created only inside explorer.
        -- Use `''` (empty string) to not create one.
        mappings = {
            close = "q",
            go_in = "L",
            go_in_plus = "l",
            go_out = "h",
            go_out_plus = "H",
            mark_goto = "'",
            mark_set = "m",
            reset = "<BS>",
            reveal_cwd = "@",
            show_help = "g?",
            synchronize = "=",
            trim_left = "<",
            trim_right = ">",
        },

        -- General options
        options = {
            -- Whether to delete permanently or move into module-specific trash
            permanent_delete = false,
            -- Whether to use for editing directories
            use_as_default_explorer = true,
            -- Timeout for synchronous LSP integration requests
            lsp_timeout = 1000,
        },

        -- Customization of explorer windows
        windows = {
            -- Maximum number of windows to show side by side
            max_number = 3,
            -- Whether to show preview of file/directory under cursor
            preview = true,
            -- Width of focused window
            width_focus = 50,
            -- Width of non-focused window
            width_nofocus = 25,
            -- Width of preview window
            width_preview = 75,
        },
    })
    keymap({ "n", "v" }, "<leader>em", function()
        if not MiniFiles.close() then
            MiniFiles.open(vim.api.nvim_buf_get_name(0))
        end
    end, { desc = "mini.files: toggle explorer", silent = false })

    -- toggle hidden files
    local show_dotfiles = true
    local filter_show = function(fs_entry)
        return true
    end

    local filter_hide = function(fs_entry)
        return not vim.startswith(fs_entry.name, ".")
    end

    local toggle_dotfiles = function()
        show_dotfiles = not show_dotfiles
        local new_filter = show_dotfiles and filter_show or filter_hide
        MiniFiles.refresh({ content = { filter = new_filter } })
    end

    vim.api.nvim_create_autocmd("User", {
        pattern = "MiniFilesBufferCreate",
        callback = function(args)
            local buf_id = args.data.buf_id
            -- Tweak left-hand side of mapping to your liking
            vim.keymap.set(
                "n",
                "g.",
                toggle_dotfiles,
                { buffer = buf_id, silent = false, desc = "mini.files: toggle hidden files" }
            )
        end,
    })

    -- open file in splits
    local map_split = function(buf_id, lhs, direction)
        local rhs = function()
            -- Make new window and set it as target
            local cur_target = MiniFiles.get_explorer_state().target_window
            local new_target = vim.api.nvim_win_call(cur_target, function()
                vim.cmd(direction .. " split")
                return vim.api.nvim_get_current_win()
            end)

            MiniFiles.set_target_window(new_target)

            -- This intentionally doesn't act on file under cursor in favor of
            -- explicit "go in" action (`l` / `L`). To immediately open file,
            -- add appropriate `MiniFiles.go_in()` call instead of this comment.
        end

        -- Adding `desc` will result into `show_help` entries
        local desc = "mini.files: Split " .. direction
        vim.keymap.set("n", lhs, rhs, { buffer = buf_id, desc = desc })
    end

    vim.api.nvim_create_autocmd("User", {
        pattern = "MiniFilesBufferCreate",
        callback = function(args)
            local buf_id = args.data.buf_id
            -- Tweak keys to your liking
            map_split(buf_id, "<C-s>", "belowright horizontal")
            map_split(buf_id, "<C-v>", "belowright vertical")
            map_split(buf_id, "<C-t>", "tab")
        end,
    })

    -- Set focused directory as current working directory
    local set_cwd = function()
        local path = (MiniFiles.get_fs_entry() or {}).path
        if path == nil then
            return vim.notify("Cursor is not on valid entry")
        end
        vim.fn.chdir(vim.fs.dirname(path))
        vim.notify("cd " .. vim.fn.getcwd(), vim.log.levels.INFO, {
            id = "mini.files.set_cwd",
            title = "Set CWD",
            timeout = 2000,
        })
    end

    -- Yank in register full path of entry under cursor
    local yank_path = function()
        local path = (MiniFiles.get_fs_entry() or {}).path
        if path == nil then
            return vim.notify("Cursor is not on valid entry")
        end
        vim.fn.setreg(vim.v.register, path)
        vim.notify('yanked "' .. path .. '"', vim.log.levels.INFO, {
            id = "mini.files.yank_path",
            title = "yank",
            timeout = 2000,
        })
    end

    -- Open path with system default handler (useful for non-text files)
    local ui_open = function()
        vim.ui.open(MiniFiles.get_fs_entry().path)
    end

    vim.api.nvim_create_autocmd("User", {
        pattern = "MiniFilesBufferCreate",
        callback = function(args)
            local b = args.data.buf_id
            vim.keymap.set("n", "gw", set_cwd, { buffer = b, desc = "mini.files: Set cwd" })
            vim.keymap.set("n", "gX", ui_open, { buffer = b, desc = "mini.files: OS open" })
            vim.keymap.set("n", "gy", yank_path, { buffer = b, desc = "mini.files: Yank path" })
        end,
    })
end

local function mini_jump_setup()
    require("mini.jump").setup({
        -- Module mappings. Use `''` (empty string) to disable one.
        mappings = {
            forward = "f",
            backward = "F",
            forward_till = "t",
            backward_till = "T",
            repeat_jump = "",
        },

        -- Delay values (in ms) for different functionalities. Set any of them to
        -- a very big number (like 10^7) to virtually disable.
        delay = {
            -- Delay between jump and highlighting all possible jumps
            highlight = 250,

            -- Delay between jump and automatic stop if idle (no jump is done)
            idle_stop = 10000000,
        },

        -- Whether to disable showing non-error feedback
        -- This also affects (purely informational) helper messages shown after
        -- idle time if user input is required.
        silent = false,
    })
end

local function mini_move_setup()
    require("mini.move").setup({
        -- Module mappings. Use `''` (empty string) to disable one.
        mappings = {
            -- Move visual selection in Visual mode. Defaults are Alt (Meta) + hjkl.
            left = "<A-H>",
            right = "<A-L>",
            down = "<A-J>",
            up = "<A-K>",

            -- Move current line in Normal mode
            line_left = "<A-H>",
            line_right = "<A-L>",
            line_down = "<A-J>",
            line_up = "<A-K>",
        },

        -- Options which control moving behavior
        options = {
            -- Automatically reindent selection during linewise vertical move
            reindent_linewise = true,
        },
    })
end

local function mini_ai_setup()
    local spec_treesitter = require("mini.ai").gen_spec.treesitter
    require("mini.ai").setup({
        -- Custom textobjects to be used on top of builtin ones.
        -- For more information with examples see, [`:h MiniAi.config`](../doc/mini-ai.qmd#miniai.config).
        custom_textobjects = {
            -- f is default functions call,
            -- a is default argument,
            m = spec_treesitter({ a = "@function.outer", i = "@function.inner" }),
            c = spec_treesitter({ a = "@class.outer", i = "@class.inner" }),
            i = spec_treesitter({ a = "@conditional.outer", i = "@conditional.inner" }),
            l = spec_treesitter({ a = "@loop.outer", i = "@loop.inner" }),
            -- z (scope) is handled by nvim-tresitter-textobjects
        },

        -- Module mappings. Use `''` (empty string) to disable one.
        mappings = {
            -- Main textobject prefixes
            around = "a",
            inside = "i",

            -- Next/last variants
            -- NOTE: This (deliberately) overrides Neovim>=0.12 built-in incremental
            -- selection mappings. See [`:h MiniAi-default-an-in`](../doc/mini-ai.qmd#miniai-default-an-in) for more details.
            around_next = "an",
            inside_next = "in",
            around_last = "al",
            inside_last = "il",

            -- Move cursor to corresponding edge of `a` textobject
            goto_left = "g[",
            goto_right = "g]",
        },

        -- Number of lines within which textobject is searched
        n_lines = 150,

        -- How to search for object (first inside current line, then inside
        -- neighborhood). One of 'cover', 'cover_or_next', 'cover_or_prev',
        -- 'cover_or_nearest', 'next', 'previous', 'nearest'.
        search_method = "cover_or_next",

        -- Whether to disable showing non-error feedback
        -- This also affects (purely informational) helper messages shown after
        -- idle time if user input is required.
        silent = false,
    })
end

local function mini_surround_setup()
    require("mini.surround").setup({
        -- Custom surroundings to be used on top of builtin ones.
        -- For more information with examples, see [`:h MiniSurround.config`](../doc/mini-surround.qmd#minisurround.config).
        custom_surroundings = {},

        -- Duration (in ms) of highlight when calling [`MiniSurround.highlight()`](../doc/mini-surround.qmd#minisurround.highlight)
        highlight_duration = 500,

        -- Module mappings. Use `''` (empty string) to disable one.
        mappings = {
            add = "sa", -- Add surrounding in Normal and Visual modes
            delete = "sd", -- Delete surrounding
            find = "sf", -- Find surrounding (to the right)
            find_left = "sF", -- Find surrounding (to the left)
            highlight = "sh", -- Highlight surrounding
            replace = "sr", -- Replace surrounding

            suffix_last = "l", -- Suffix to search with "prev" method
            suffix_next = "n", -- Suffix to search with "next" method
        },

        -- Number of lines within which surrounding is searched
        n_lines = 20,

        -- Whether to respect selection type:
        -- - Place surroundings on separate lines in linewise mode.
        -- - Place surroundings on each line in blockwise mode.
        respect_selection_type = true,

        -- How to search for surrounding (first inside current line, then inside
        -- neighborhood). One of 'cover', 'cover_or_next', 'cover_or_prev',
        -- 'cover_or_nearest', 'next', 'prev', 'nearest'. For more details,
        -- see [`:h MiniSurround.config`](../doc/mini-surround.qmd#minisurround.config).
        search_method = "cover",

        -- Whether to disable showing non-error feedback
        -- This also affects (purely informational) helper messages shown after
        -- idle time if user input is required.
        silent = false,
    })
end

function M.config()
    mini_files_setup()
    mini_jump_setup()
    mini_move_setup()
    mini_ai_setup()
    mini_surround_setup()
end

return M
