local M = {
    "catppuccin/nvim",
    commit = "e068ab5f8261f23f6f71ffd8791ae40315b77b9c",
    priority = 1001,
    lazy = false,
    name = "catppuccin",
}

function M.config()
    local status_ok, _ = pcall(vim.cmd.colorscheme, M.name)
    if not status_ok then
        return
    end

    require("catppuccin").setup({
        flavour = "mocha", -- latte, frappe, macchiato, mocha
        background = { -- :h background
            light = "latte",
            dark = "mocha",
        },
        transparent_background = false, -- disables setting the background color.
        show_end_of_buffer = false, -- shows the '~' characters after the end of buffers
        term_colors = false, -- sets terminal colors (e.g. `g:terminal_color_0`)
        dim_inactive = {
            enabled = false, -- dims the background color of inactive window
            shade = "dark",
            percentage = 0.15, -- percentage of the shade to apply to the inactive window
        },
        no_italic = false, -- Force no italic
        no_bold = false, -- Force no bold
        no_underline = false, -- Force no underline
        styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
            comments = { "italic" }, -- Change the style of comments
            conditionals = { "italic" },
            loops = {},
            functions = {},
            keywords = {},
            strings = {},
            variables = {},
            numbers = {},
            booleans = {},
            properties = {},
            types = {},
            operators = {},
            -- miscs = {}, -- Uncomment to turn off hard-coded styles
        },
        color_overrides = {},
        custom_highlights = {},
        default_integrations = true,
        auto_integrations = true,
        integrations = {
            cmp = true,
            dap = true,
            gitsigns = true,
            nvimtree = true,
            treesitter = true,
            notify = false,
            fzf = true,
            lsp_trouble = true,
            lualine = {
                all = function(C)
                    local transparent_bg = C.transparent_background and "NONE" or C.mantle
                    return {
                        normal = {
                            a = { bg = C.blue, fg = C.mantle, gui = "bold" },
                            b = { bg = C.surface0, fg = C.blue },
                            c = { bg = transparent_bg, fg = C.text },
                        },
                        insert = {
                            a = { bg = C.green, fg = C.base, gui = "bold" },
                            b = { bg = C.surface0, fg = C.green },
                        },
                        terminal = {
                            a = { bg = C.pink, fg = C.base, gui = "bold" },
                            b = { bg = C.surface0, fg = C.pink },
                        },
                        command = {
                            a = { bg = C.peach, fg = C.base, gui = "bold" },
                            b = { bg = C.surface0, fg = C.peach },
                        },
                        visual = {
                            a = { bg = C.mauve, fg = C.base, gui = "bold" },
                            b = { bg = C.surface0, fg = C.mauve },
                        },
                        replace = {
                            a = { bg = C.red, fg = C.base, gui = "bold" },
                            b = { bg = C.surface0, fg = C.red },
                        },
                        -- opending = {
                        -- 	a = { bg = C.teal, fg = C.base, gui = "bold" },
                        -- 	b = { bg = C.surface0, fg = C.teal },
                        -- },
                        inactive = {
                            a = { bg = transparent_bg, fg = C.blue },
                            b = { bg = transparent_bg, fg = C.surface1, gui = "bold" },
                            c = { bg = transparent_bg, fg = C.overlay0 },
                        },
                    }
                end,
            },
            telescope = {
                enabled = true,
            },
            illuminate = {
                enabled = true,
                lsp = true,
            },
            indent_blankline = {
                enabled = true,
                scope_color = "lavender", -- catppuccin color (eg. `lavender`) Default: text
                colored_indent_levels = true,
            },
            dropbar = {
                enabled = true,
                color_mode = true, -- enable color for kind's texts, not just kind's icons
            },
            snacks = true,
            rainbow_delimiters = true,
            mason = false,
            native_lsp = {
                enabled = true,
                virtual_text = {
                    errors = { "italic" },
                    hints = { "italic" },
                    warnings = { "italic" },
                    information = { "italic" },
                    ok = { "italic" },
                },
                underlines = {
                    errors = { "underline" },
                    hints = { "underline" },
                    warnings = { "underline" },
                    information = { "underline" },
                    ok = { "underline" },
                },
                inlay_hints = {
                    background = true,
                },
            },
            mini = {
                enabled = true,
                indentscope_color = "",
            },
            -- For more plugins integrations please scroll down (https://github.com/catppuccin/nvim#integrations)
        },
    })

    local colors = require("catppuccin.palettes").get_palette()

    -- highlight group overrides

    -- to make current line number pop
    vim.api.nvim_set_hl(0, "CursorLineNr", { bg = "NONE", fg = colors.sky, bold = true })

    -- for cmp border
    vim.api.nvim_set_hl(0, "CmpBorder", { bg = "NONE", fg = colors.green })

    -- split pane window border
    vim.api.nvim_set_hl(0, "WinSeparator", { bg = "NONE", fg = colors.crust })

    -- all flooting window borders
    vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE", fg = colors.green })

    -- fzf lua
    -- https://github.com/ibhagwan/fzf-lua#highlights
    vim.api.nvim_set_hl(0, "FzfLuaBorder", { bg = "NONE", fg = colors.peach })

    -- mini.files
    vim.api.nvim_set_hl(0, "MiniFilesBorder", { bg = "NONE", fg = colors.mauve })
    -- vim.api.nvim_set_hl(0, "MiniFilesCursorLine", { bg = colors.surface1, fg = "NONE" })
    vim.api.nvim_set_hl(0, "MiniFilesCursorLine", { bg = "#b394d6", fg = colors.base })
    vim.api.nvim_set_hl(0, "MiniFilesTitleFocused", { bg = "NONE", fg = colors.mauve })

    -- snacks
    vim.api.nvim_set_hl(0, "SnacksPickerBorder", { fg = colors.pink, bg = "NONE" })
    vim.api.nvim_set_hl(0, "SnacksPickerPrompt", { fg = colors.pink, bg = "NONE" })
    vim.api.nvim_set_hl(0, "SnacksPickerListCursorLine", { fg = "NONE", bg = colors.surface1 })
    vim.api.nvim_set_hl(0, "SnacksPickerMatch", { fg = colors.base, bg = "#cc94be" })
    vim.api.nvim_set_hl(0, "SnacksIndent", { fg = colors.surface2, bg = "NONE" })
    vim.api.nvim_set_hl(0, "SnacksIndentScope", { fg = colors.teal, bg = "NONE" })
    vim.api.nvim_set_hl(0, "SnacksIndentChunk", { fg = colors.teal, bg = "NONE" })
    vim.api.nvim_set_hl(0, "SnacksIndent1", { fg = colors.red })
    vim.api.nvim_set_hl(0, "SnacksIndent2", { fg = colors.peach })
    vim.api.nvim_set_hl(0, "SnacksIndent3", { fg = colors.blue })
    vim.api.nvim_set_hl(0, "SnacksIndent4", { fg = colors.yellow })
    vim.api.nvim_set_hl(0, "SnacksIndent5", { fg = colors.green })
    vim.api.nvim_set_hl(0, "SnacksIndent6", { fg = colors.mauve })
    vim.api.nvim_set_hl(0, "SnacksIndent7", { fg = colors.pink })

    -- for rainbow brackets
    vim.api.nvim_set_hl(0, "RainbowDelimiter1", { fg = colors.red })
    vim.api.nvim_set_hl(0, "RainbowDelimiter2", { fg = colors.peach })
    vim.api.nvim_set_hl(0, "RainbowDelimiter3", { fg = colors.blue })
    vim.api.nvim_set_hl(0, "RainbowDelimiter4", { fg = colors.yellow })
    vim.api.nvim_set_hl(0, "RainbowDelimiter5", { fg = colors.green })
    vim.api.nvim_set_hl(0, "RainbowDelimiter6", { fg = colors.mauve })
    vim.api.nvim_set_hl(0, "RainbowDelimiter7", { fg = colors.pink })

    -- dap current stopped line
    vim.api.nvim_set_hl(0, "DapStoppedCursorHL", { fg = "#FFCC00", bg = "None" })
    vim.api.nvim_set_hl(0, "DapStoppedLineHL", { bg = "#4C3819" })

    -- for nvim-navic
    vim.api.nvim_set_hl(0, "NavicIconsFile", { default = true, fg = "#89b4fa" })
    vim.api.nvim_set_hl(0, "NavicIconsModule", { default = true, fg = "#cba6f7" })
    vim.api.nvim_set_hl(0, "NavicIconsNamespace", { default = true, fg = "#f38ba8" })
    vim.api.nvim_set_hl(0, "NavicIconsPackage", { default = true, fg = "#9ece6a" })
    vim.api.nvim_set_hl(0, "NavicIconsClass", { default = true, fg = "#f9e2af" })
    vim.api.nvim_set_hl(0, "NavicIconsMethod", { default = true, fg = "#89b4fa" })
    vim.api.nvim_set_hl(0, "NavicIconsProperty", { default = true, fg = "#89dceb" })
    vim.api.nvim_set_hl(0, "NavicIconsField", { default = true, fg = "#94e2d5" })
    vim.api.nvim_set_hl(0, "NavicIconsConstructor", { default = true, fg = "#fab387" })
    vim.api.nvim_set_hl(0, "NavicIconsEnum", { default = true, fg = "#fab387" })
    vim.api.nvim_set_hl(0, "NavicIconsInterface", { default = true, fg = "#b4befe" })
    vim.api.nvim_set_hl(0, "NavicIconsFunction", { default = true, fg = "#a6e3a1" })
    vim.api.nvim_set_hl(0, "NavicIconsVariable", { default = true, fg = "#f5c2e7" })
    vim.api.nvim_set_hl(0, "NavicIconsConstant", { default = true, fg = "#f2cdcd" })
    vim.api.nvim_set_hl(0, "NavicIconsString", { default = true, fg = "#a6e3a1" })
    vim.api.nvim_set_hl(0, "NavicIconsNumber", { default = true, fg = "#fab387" })
    vim.api.nvim_set_hl(0, "NavicIconsBoolean", { default = true, fg = "#cba6f7" })
    vim.api.nvim_set_hl(0, "NavicIconsArray", { default = true, fg = "#94e2d5" })
    vim.api.nvim_set_hl(0, "NavicIconsObject", { default = true, fg = "#f5c2e7" })
    vim.api.nvim_set_hl(0, "NavicIconsKey", { default = true, fg = "#f9e2af" })
    vim.api.nvim_set_hl(0, "NavicIconsNull", { default = true, fg = "#45475a" })
    vim.api.nvim_set_hl(0, "NavicIconsEnumMember", { default = true, fg = "#f5c2e7" })
    vim.api.nvim_set_hl(0, "NavicIconsStruct", { default = true, fg = "#fab387" })
    vim.api.nvim_set_hl(0, "NavicIconsEvent", { default = true, fg = "#f38ba8" })
    vim.api.nvim_set_hl(0, "NavicIconsOperator", { default = true, fg = "#89dceb" })
    vim.api.nvim_set_hl(0, "NavicIconsTypeParameter", { default = true, fg = "#b4befe" })
    vim.api.nvim_set_hl(0, "NavicText", { default = true, fg = "#cdd6f4" })
    vim.api.nvim_set_hl(0, "NavicSeparator", { default = true, fg = "#585b70" })
end

return M
