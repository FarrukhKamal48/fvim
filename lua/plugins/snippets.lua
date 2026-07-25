local M = {
    "L3MON4D3/LuaSnip",
    commit = "642b0c595e11608b4c18219e93b88d7637af27bc",
    -- follow latest release.
    version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
    lazy = true,
    -- install jsregexp (optional!).
    build = "make install_jsregexp",

    dependencies = {
        "rafamadriz/friendly-snippets",
        commit = "6cd7280adead7f586db6fccbd15d2cac7e2188b9",
    },
}

function M.config()
    local ls = require("luasnip")

    vim.keymap.set({ "i" }, "<C-K>", function()
        ls.expand()
    end, { silent = false })
    vim.keymap.set({ "i", "s" }, "<C-L>", function()
        ls.jump(1)
    end, { silent = false })
    vim.keymap.set({ "i", "s" }, "<C-J>", function()
        ls.jump(-1)
    end, { silent = false })

    vim.keymap.set({ "i", "s" }, "<C-E>", function()
        if ls.choice_active() then
            ls.change_choice(1)
        end
    end, { silent = false })
end

return M
