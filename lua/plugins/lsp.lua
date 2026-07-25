local M = {
    "neovim/nvim-lspconfig",
    commit = "d224a1920728ba129880efc700d4a0180ac4ecbb",
    event = "VeryLazy",
    dependencies = {
        { "williamboman/mason.nvim", commit = "2a6940af80375532e5e9e7c1f2fc6319a1b7a69d" },
        { "williamboman/mason-lspconfig.nvim", commit = "47059d71b42d74b0a1e9f61c1d99d301039c3b5b" },
        { "hrsh7th/cmp-nvim-lsp", commit = "cbc7b02bb99fae35cb42f514762b89b5126651ef" },
        { "hrsh7th/cmp-buffer", commit = "b74fab3656eea9de20a9b8116afa3cfc4ec09657" },
        { "hrsh7th/cmp-path", commit = "c642487086dbd9a93160e1679a1327be111cbc25" },
        { "hrsh7th/cmp-calc", commit = "5947b412da67306c5b68698a02a846760059be2e" },
        { "hrsh7th/cmp-cmdline", commit = "d126061b624e0af6c3a556428712dd4d4194ec6d" },
        { "hrsh7th/nvim-cmp", commit = "a1d504892f2bc56c2e79b65c6faded2fd21f3eca" },
        { "L3MON4D3/LuaSnip", commit = "642b0c595e11608b4c18219e93b88d7637af27bc" },
        { "saadparwaiz1/cmp_luasnip", commit = "98d9cb5c2c38532bd9bdb481067b20fea8f32e90" },
        { "j-hui/fidget.nvim", commit = "6f793b2bcd2d35e201c09520f698bb763220908a" },
    },
}

function M.config()
    local cmp = require("cmp")
    local cmp_lsp = require("cmp_nvim_lsp")
    local capabilities =
    vim.tbl_deep_extend("force", {}, vim.lsp.protocol.make_client_capabilities(), cmp_lsp.default_capabilities())
    require("fidget").setup({})
    require("mason").setup()
    require("mason-lspconfig").setup({
        ensure_installed = {
            "rust_analyzer",
            "bashls",
            "clangd",
            "lua_ls",
            "pyright",
            "vtsls",
            "yamlls",
            "gopls",
            "tailwindcss",
        },
        handlers = {
            function(server_name) -- default handler (optional)
                require("lspconfig")[server_name].setup({
                    capabilities = capabilities,
                })
            end,

            zls = function()
                local lspconfig = require("lspconfig")
                lspconfig.zls.setup({
                    root_dir = lspconfig.util.root_pattern(".git", "build.zig", "zls.json"),
                    settings = {
                        zls = {
                            enable_inlay_hints = true,
                            enable_snippets = true,
                            warn_style = true,
                        },
                    },
                })
                vim.g.zig_fmt_parse_errors = 0
                vim.g.zig_fmt_autosave = 0
            end,
            ["lua_ls"] = function()
                local lspconfig = require("lspconfig")

                lspconfig.lua_ls.setup({
                    capabilities = capabilities,
                    settings = {
                        Lua = {
                            runtime = {
                                version = "LuaJIT",
                            },
                            diagnostics = {
                                globals = { "vim" },
                            },
                            workspace = {
                                library = vim.api.nvim_get_runtime_file("", true),
                                checkThirdParty = false,
                            },
                            format = {
                                enable = true,
                                -- Put format options here
                                -- NOTE: the value should be STRING!!
                                defaultConfig = {
                                    indent_style = "space",
                                    indent_size = "2",
                                },
                            },
                        },
                    },
                })
            end,
            ["tailwindcss"] = function()
                local lspconfig = require("lspconfig")
                lspconfig.tailwindcss.setup({
                    capabilities = capabilities,
                    filetypes = {
                        "html",
                        "css",
                        "scss",
                        "javascript",
                        "javascriptreact",
                        "typescript",
                        "typescriptreact",
                        "vue",
                        "svelte",
                        "heex",
                    },
                })
            end,
        },
    })

    vim.keymap.set("n", "<leader>le", vim.diagnostic.open_float, { desc = "lsp: diagnostic on current line", silent = false })
    vim.keymap.set("n", "<leader>ln", vim.diagnostic.goto_next, { desc = "lsp: got to next diagnostic", silent = false })
    vim.keymap.set("n", "<leader>lp", vim.diagnostic.goto_prev, { desc = "lsp: got to prev diagnostic", silent = false })

    vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(ev)
            -- Enable completion triggered by <c-x><c-o>
            vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

            local function keymap(mode, binding, command, desc)
                vim.keymap.set(mode, binding, command, { buffer = ev.buf, silent = false, desc = desc })
            end

            -- Buffer local mappings.
            -- See `:help vim.lsp.*` for documentation on any of the below functions
            keymap("n", "<leader>lg", vim.lsp.buf.definition, "lsp: go to definition")
            keymap("n", "<leader>lh", vim.lsp.buf.hover, "lsp: hover under cursor")
            keymap("n", "<leader>lr", vim.lsp.buf.rename, "lsp: rename under cursor")
            keymap("i", "<C-h>", vim.lsp.buf.signature_help, "lsp: function signature help")
            keymap("n", "<leader>la", vim.lsp.buf.code_action, "lsp: list code actions")
            keymap("n", "<leader>lG", vim.lsp.buf.declaration, "lsp: go to declaration")
            keymap("n", "<leader>lI", vim.lsp.buf.implementation, "lsp: got to implementation")
            keymap("n", "<leader>lR", vim.lsp.buf.references, "lsp: list references under cursor")
        end,
    })

    -- vim.keymap.set("n", "<leader>vws", vim.lsp.buf.workspace_symbol, { silent = false })

    -- local kind_icons = {
    --     Text = "󰉿", Method = "m", Function = "󰊕", Constructor = "",
    --     Field = "", Variable = "󰆧", Class = "󰌗", Interface = "",
    --     Module = "", Property = "", Unit = "", Value = "󰎠",
    --     Enum = "", Keyword = "󰌋", Snippet = "", Color = "󰏘",
    --     File = "󰈙", Reference = "", Folder = "󰉋", EnumMember = "",
    --     Constant = "󰇽", Struct = "", Event = "", Operator = "󰆕",
    --     TypeParameter = "󰊄", Codeium = "󰚩", Copilot = "",
    -- }

    cmp.setup({
        snippet = {
            expand = function(args)
                require("luasnip").lsp_expand(args.body) -- For `luasnip` users.
            end,
        },
        mapping = cmp.mapping.preset.insert({
            ["<C-k>"] = cmp.mapping.select_prev_item(),
            ["<C-j>"] = cmp.mapping.select_next_item(),
            ["<Tab>"] = cmp.mapping.confirm({ select = true }),
            ["<C-Space>"] = cmp.mapping.complete(),
        }),
        formatting = {
            fields = { "abbr", "kind", "menu" },
            -- format = function(entry, vim_item)
            --     vim_item.kind = kind_icons[vim_item.kind]
            --     vim_item.menu = ({
            --         nvim_lsp = "",
            --         nvim_lua = "",
            --         luasnip = "",
            --         buffer = "",
            --         path = "",
            --         emoji = "",
            --     })[entry.source.name]
            --     return vim_item
            -- end,
        },
        sources = cmp.config.sources({
            { name = "nvim_lsp" },
            { name = "luasnip" },
            { name = "path" },
            { name = "calc" },
        }, {
                { name = "buffer" },
            }),
        window = {
            completion = {
                border = "rounded",
                winhighlight = "FloatBorder:CmpBorder",
            },
            documentation = {
                border = "rounded",
                winhighlight = "FloatBorder:CmpBorder",
            },
        },
        experimental = {
            ghost_text = true,
        },
    })
    cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline({
            ["<C-j>"] = {
                c = function()
                    if cmp.visible() then
                        cmp.select_next_item()
                    else
                        cmp.complete()
                    end
                end,
            },
            ["<C-k>"] = {
                c = function()
                    if cmp.visible() then
                        cmp.select_prev_item()
                    end
                end,
            },
            ["<C-n>"] = { c = false },
            ["<C-p>"] = { c = false },
        }),
        sources = cmp.config.sources({
            { name = "path" },
        }, {
                {
                    name = "cmdline",
                    option = {
                        ignore_cmds = { "Man", "!" },
                    },
                },
            }),
    })

    local diagnostic_icons = {
        [vim.diagnostic.severity.ERROR] = "󰅚",
        [vim.diagnostic.severity.WARN] = "󰀪",
        [vim.diagnostic.severity.INFO] = "󰋽",
        [vim.diagnostic.severity.HINT] = "󰌶",
    }

    vim.diagnostic.config({
        update_in_insert = true,
        severity_sort = true,
        virtual_text = true,
        underline = true,
        signs = {
            text = diagnostic_icons,
        },
        float = {
            focusable = true,
            style = "minimal",
            border = "rounded",
            source = "always",
            header = "",
            prefix = "",
            suffix = "",
        },
    })
end

return M
