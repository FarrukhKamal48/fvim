-- no swap files
vim.opt.swapfile = false

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- use full set of 24 terminal colors
vim.opt.termguicolors = true

-- set gui font
vim.opt.guifont = "monospace:h17"

-- rounded borders for all floating windows
vim.opt.winborder = "rounded"

-- [[ Setting options ]]
-- See `:help vim.opt`

-- Make line numbers default
vim.opt.number = true
-- Relative line numbers, to help with jumping.
vim.opt.relativenumber = true
-- Width of number column
vim.opt.numberwidth = 6

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = "a"

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim.
vim.schedule(function()
    vim.opt.clipboard = "unnamedplus"
end)

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 300

-- Decrease mapped sequence wait time
vim.opt.timeoutlen = 500

-- wrap arrow (<,>) and h,l motions to prev/next line if at start/end
vim.opt.whichwrap:append("<,>,[,],h,l")

-- characters that are treated as part of a "word"
vim.opt.iskeyword:append("-", '"')

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

--Use Spaces instad of taps
vim.opt.expandtab = true
-- size for spaces using << and >>
vim.opt.shiftwidth = 4
-- size for spaces for tab
vim.opt.tabstop = 4
-- how many spaces when prassing tab
vim.opt.softtabstop = 4

-- indetation opthions
vim.opt.smarttab = true
vim.opt.smartindent = true
vim.opt.autoindent = true

-- Sets how neovim will display certain whitespace characters in the editor.
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 10

-- wrap lines if too long
vim.opt.wrap = true

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm'`
vim.opt.confirm = true

-- configure what outputs are shown in command line
vim.opt.shortmess = "ltToOcCFI"
-- height of command line
vim.opt.cmdheight = 1
-- number of items to show for command line completions
vim.opt.pumheight = 10
-- show partial commands at right side of command line
vim.opt.showcmd = true

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
    callback = function()
        vim.highlight.on_yank()
    end,
})
-- highlight search term
vim.opt.hlsearch = true

if vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
    vim.fn.chdir(vim.fn.argv(0))
end
