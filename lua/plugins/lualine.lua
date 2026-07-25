local M = {
    "nvim-lualine/lualine.nvim",
    commit = "221ce6b2d999187044529f49da6554a92f740a96",
    event = { "VimEnter", "InsertEnter", "BufReadPre", "BufAdd", "BufNew", "BufReadPost" },
    dependencies = {
        {
            "nvim-tree/nvim-web-devicons",
        },
        -- {
        -- 	"folke/trouble.nvim",
        -- },
        -- {
        -- 	"SmiteshP/nvim-navic",
        -- 	dependencies = { "neovim/nvim-lspconfig" },
        -- },
    },
}

function M.config()
    -- require("nvim-navic").setup({
    -- 	icons = {
    -- 		File = "󰈙 ",
    -- 		Module = " ",
    -- 		Namespace = "󰌗 ",
    -- 		Package = " ",
    -- 		Class = "󰌗 ",
    -- 		Method = "󰆧 ",
    -- 		Property = " ",
    -- 		Field = " ",
    -- 		Constructor = " ",
    -- 		Enum = "󰕘",
    -- 		Interface = "󰕘",
    -- 		Function = "󰊕 ",
    -- 		Variable = "󰆧 ",
    -- 		Constant = "󰏿 ",
    -- 		String = "󰀬 ",
    -- 		Number = "󰎠 ",
    -- 		Boolean = "◩ ",
    -- 		Array = "󰅪 ",
    -- 		Object = "󰅩 ",
    -- 		Key = "󰌋 ",
    -- 		Null = "󰟢 ",
    -- 		EnumMember = " ",
    -- 		Struct = "󰌗 ",
    -- 		Event = " ",
    -- 		Operator = "󰆕 ",
    -- 		TypeParameter = "󰊄 ",
    -- 		enabled = true,
    -- 	},
    -- 	lsp = {
    -- 		auto_attach = true,
    -- 		preference = nil,
    -- 	},
    -- 	highlight = true,
    -- 	separator = " ",
    -- 	depth_limit = 0,
    -- 	depth_limit_indicator = "..",
    -- 	safe_output = true,
    -- 	lazy_update_context = false,
    -- 	click = false,
    -- 	format_text = function(text)
    -- 		return text
    -- 	end,
    -- })
    --
    -- vim.api.nvim_create_autocmd("BufWinEnter", {
    -- 	group = vim.api.nvim_create_augroup("infidel/winbar", { clear = true }),
    -- 	desc = "nvim-navic attach winbar",
    -- 	callback = function(args)
    -- 		if
    -- 			not vim.api.nvim_win_get_config(0).zindex -- Not a floating window
    -- 			and vim.bo[args.buf].buftype == "" -- Normal buffer
    -- 			and vim.api.nvim_buf_get_name(args.buf) ~= "" -- Has a file name
    -- 		then
    -- 			vim.wo.winbar = " %{%v:lua.require'nvim-navic'.get_location()%}"
    -- 		end
    -- 	end,
    -- })

    -- vim.api.nvim_create_autocmd(
    -- 	{
    -- 		"BufWinEnter",
    -- 		"BufWritePost",
    -- 		"CursorMoved",
    -- 		"CursorMovedI",
    -- 	},
    -- 	{
    -- 		group = vim.api.nvim_create_augroup("infidel/winbar", { clear = true }),
    -- 		desc = "trouble.statusline lsp document symbols attach winbar",
    -- 		callback = function(args)
    -- 			if
    -- 				not vim.api.nvim_win_get_config(0).zindex -- Not a floating window
    -- 				and vim.bo[args.buf].buftype == "" -- Normal buffer
    -- 				and vim.api.nvim_buf_get_name(args.buf) ~= "" -- Has a file name
    -- 			then
    -- 				local lsp_document_symbols = require("trouble").statusline({
    -- 					mode = "lsp_document_symbols",
    -- 					groups = {},
    -- 					title = false,
    -- 					filter = { range = true },
    -- 					format = "{kind_icon}{symbol.name:Normal}",
    -- 					-- The following line is needed to fix the background color
    -- 					-- Set it to the lualine section you want to use
    -- 					-- hl_group = "lualine_c_normal",
    -- 				})
    -- 				vim.wo.winbar = " " .. lsp_document_symbols.get()
    -- 			end
    -- 		end,
    -- 	}
    -- )

    local left_half = ""
    local right_half = ""

    local mode = {
        "mode",
        fmt = function(str)
            return string.sub(str, 1, 3)
        end,
        padding = 0,
        separator = {
            left = left_half,
            right = right_half
        },
    }

    local filename = {
        "filename",
        path = 3,
        icons_enabled = true,
        file_status = true,
        newfile_status = true,
        shorting_target = 40,
        symbols = {
            modified = "●",
            readonly = "RO",
            unnamed = "[No Name]",
            newfile = "[New]",
        },
        padding = { left = 1, right = 0 },
        separator = { left = "", right = right_half },
    }

    local diagnostics = {
        "diagnostics",
        sources = { "nvim_diagnostic" },
        sections = { "error", "warn" },
        symbols = { error = " ", warn = " " },
        colored = true,
        always_visible = false,
    }

    local location = {
        "location",
        padding = { left = 0, right = 1 },
        separator = { left = left_half, right = "" },
    }

    local progress = {
        "progress",
        padding = 0,
        separator = { left = left_half, right = right_half },
    }

    local function first_to_second_buf_dist(center_bufnr, target_bufnr, buffers)
        -- If checking the buffer against itself
        if center_bufnr == target_bufnr then
            return 0
        end

        -- Find the indices of both buffers
        local center_idx, target_idx = nil, nil
        for i, buf in ipairs(buffers) do
            if buf.bufnr == center_bufnr then
                center_idx = i
            end
            if buf.bufnr == target_bufnr then
                target_idx = i
            end
        end

        -- If either buffer is not found in the listed buffers
        if not center_idx or not target_idx then
            return false
        end

        -- Check if the absolute difference between their positions is exactly 1
        return target_idx - center_idx
    end

    local buffers = {
        "buffers",
        icons_enabled = false,
        show_filename_only = true, -- Shows shortened relative path when set to false.
        hide_filename_extension = false, -- Hide filename extension when set to true.
        show_modified_status = true, -- Shows indicator when the buffer is modified.

        mode = 0, -- 0: Shows buffer name
        -- 1: Shows buffer index
        -- 2: Shows buffer name + buffer index
        -- 3: Shows buffer number
        -- 4: Shows buffer name + buffer number

        max_length = function()
            return vim.o.columns * 2 / 3
        end,
        filetype_names = {
            lazy = "LAZY",
            mason = "MASON",
            fzf = "FZF",
            snacks_input = "INPUT",
            snacks_picker_input = "PICKER INPUT",
            snacks_picker_list = "EXPLORER",
            trouble = "TROUBLE",
            -- dap_view_term = "DAP-TERM",
        }, -- Shows specific buffer name for that filetype ( { `filetype` = `buffer_name`, ... } )

        use_mode_colors = true,

        symbols = {
            modified = " ●", -- Text to show when the buffer is modified
            alternate_file = "", -- Text to show to identify the alternate file
            directory = "", -- Text to show when the buffer is a directory
        },

        fmt = function(name, context)
            local bufs = vim.t.bufs or vim.fn.getbufinfo({ buflisted = 1 })
            local is_first = #bufs > 0 and bufs[1].bufnr == context.bufnr

            local filetype = name:match("[^.]+$") or vim.bo[context.bufnr].filetype
            local icon, _ = require("nvim-web-devicons").get_icon(name, filetype, { default = true })

            local active_to_context_buf_dist =
            first_to_second_buf_dist(vim.api.nvim_get_current_buf(), context.bufnr, bufs)

            local content = icon .. " " .. name

            if active_to_context_buf_dist == 0 then
                if is_first then
                    return content
                else
                    return " " .. content
                end
            elseif active_to_context_buf_dist == 1 then
                return " " .. content .. " "
            elseif active_to_context_buf_dist == -1 then
                return " " .. content
            else
                return " " .. content .. " "
            end
        end,

        padding = 0,
        separator = { left = left_half, right = right_half },
    }

    local diffs = {
        "diff",
        colored = true,
        symbols = { added = " ", modified = " ", removed = " " },
        cond = function()
            return vim.o.columns > 60
        end,
        padding = { left = 1, right = 1 },
        separator = { left = left_half, right = "" },
    }

    local branch = {
        "branch",
        padding = { left = 0, right = 0 },
        separator = { left = left_half, right = right_half },
    }

    require("lualine").setup({
        options = {
            theme = "catppuccin-nvim",
            globalstatus = true,
            icons_enabled = true,
            component_separators = "",
            section_separators = { left = right_half, right = left_half },
            disabled_filetypes = { "alpha", "dashboard" },
            always_divide_middle = true,
            always_show_tabline = true,
            refresh = {
                statusline = 1000,
                tabline = 1000,
                winbar = 1000,
                refresh_time = 16, -- ~60fps
                events = {
                    "WinEnter",
                    "BufEnter",
                    "BufWritePost",
                    "SessionLoadPost",
                    "FileChangedShellPost",
                    "VimResized",
                    "Filetype",
                    "CursorMoved",
                    "CursorMovedI",
                    "ModeChanged",
                },
            },
        },
        sections = {
            lualine_a = { mode },
            lualine_b = { filename },
            lualine_c = { diagnostics },
            lualine_x = {},
            lualine_y = { location },
            lualine_z = { progress },
        },
        tabline = {
            lualine_a = { buffers },
            lualine_b = {},
            lualine_c = {},
            lualine_x = {},
            lualine_y = { diffs },
            lualine_z = { branch },
        },
    })
end

return M
