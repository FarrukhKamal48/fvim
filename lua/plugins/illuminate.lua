local M = {
    "RRethy/vim-illuminate",
    event = "BufWinEnter",
    commit = "0d1e93684da00ab7c057410fecfc24f434698898",
}

function M.config()
    local illuminate = require "illuminate"
    vim.g.Illuminate_ftblacklist = { "alpha", "NvimTree" }

    illuminate.configure {
        providers = {
            "lsp",
            "treesitter",
            "regex",
        },
        delay = 200,
        filetypes_denylist = {
            "dirvish",
            "fugitive",
            "alpha",
            "NvimTree",
            "packer",
            "neogitstatus",
            "Trouble",
            "lir",
            "Outline",
            "spectre_panel",
            "toggleterm",
            "DressingSelect",
            "TelescopePrompt",
        },
        filetypes_allowlist = {},
        modes_denylist = {},
        modes_allowlist = {},
        providers_regex_syntax_denylist = {},
        providers_regex_syntax_allowlist = {},
        under_cursor = true,
        large_file_cutoff = 10000,
    }
end

return M
