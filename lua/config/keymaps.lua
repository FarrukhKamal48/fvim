-- Shorten function name
local keymap = vim.keymap.set

--Remap space as leader key
keymap("", "<Space>", "<Nop>", { desc = "remap space as leader key", silent = false })
vim.g.mapleader = " "

-- Modes
--   normal_mode = "n",
--   insert_mode = "i",
--   visual_mode = "v",
--   visual_block_mode = "x",
--   term_mode = "t",
--   command_mode = "c",

-- Screen line movement
keymap({ "n", "v", "x" }, "j", "gj", { desc = "move 1 screen line down", silent = false })
keymap({ "n", "v", "x" }, "k", "gk", { desc = "move 1 screen line down", silent = false })

-- Better navigation in insert, command and terminal mode
keymap({ "i", "c", "t" }, "<A-h>", "<Left>", { desc = "move left", silent = false })
keymap({ "i", "c", "t" }, "<A-j>", "g<Down>", { desc = "move 1 screen line down", silent = false })
keymap({ "i", "c", "t" }, "<A-k>", "g<Up>", { desc = "move 1 screen line up", silent = false })
keymap({ "i", "c", "t" }, "<A-l>", "<Right>", { desc = "move right", silent = false })

-- move like sonic
keymap({ "n", "v" }, "<S-j>", "5j", { desc = "go down 5 lines", silent = false })
keymap({ "n", "v" }, "<S-k>", "5k", { desc = "go up 5 lines", silent = false })

-- Move to START and END of FILE
keymap({ "n", "v" }, "<S-h>", "gg", { desc = "go to to start of file", silent = false })
keymap({ "n", "v" }, "<S-l>", "G", { desc = "go to end of file", silent = false })

-- Move to START and END of LINE
keymap({ "n", "v" }, "<S-m>", "0", { desc = "go to start of line", silent = false })
keymap({ "n", "v" }, "m", "$", { desc = "go to end of line", silent = false })

-- Move text up and down
-- keymap("n", "<A-J>", ":m .+1<CR>==", { desc = "shift line down", silent = false })
-- keymap("v", "<A-J>", ":m '>+1<CR>gv=gv", { desc = "shift line down", silent = false })
--
-- keymap("n", "<A-K>", ":m .-2<CR>==", { desc = "shift line up", silent = false })
-- keymap("v", "<A-K>", ":m '<-2<CR>gv=gv", { desc = "shift line up", silent = false })

-- remove 
keymap({ "n", "v" }, "]d", "J", { desc = "remove line below", silent = false })
keymap({ "n", "v" }, "[d", "kJ", { desc = "remove line above", silent = false })

-- Select EveryThing in normal_mode
keymap("n", "<C-A>", "ggVG", { desc = "select everything", silent = false })
keymap("v", "<C-A>", "<ESC>ggVG", { desc = "select everything", silent = false })

-- Better window navigation
keymap("n", "<C-h>", "<C-w>h", { desc = "navigate left window", silent = false })
keymap("n", "<C-j>", "<C-w>j", { desc = "navigate down window", silent = false })
keymap("n", "<C-k>", "<C-w>k", { desc = "navigate up window", silent = false })
keymap("n", "<C-l>", "<C-w>l", { desc = "navigate right window", silent = false })

-- Resize windows
keymap("n", "<A-h>", ":vertical resize -2<CR>", { desc = "decrease window width", silent = false })
keymap("n", "<A-j>", ":resize +2<CR>", { desc = "increase window height", silent = false })
keymap("n", "<A-k>", ":resize -2<CR>", { desc = "decrease window height", silent = false })
keymap("n", "<A-l>", ":vertical resize +2<CR>", { desc = "increase window width", silent = false })

keymap("t", "<Esc>", [[<C-\><C-n>]], { desc = "exit terminal mode", silent = false })

-- toggle line wrap
keymap({ "n", "v", "x" }, "[w", function()
	vim.opt.wrap = not vim.opt.wrap:get()
	vim.notify("vim.opt.wrap: " .. tostring(vim.opt.wrap:get()), vim.log.levels.INFO, {
		id = "vim.opt.wrap",
		title = "Line Wrap",
        timeout = 1000
	})
end, { desc = "toggle wrap lines", silent = false })

keymap({ "n", "v", "x" }, "]w", function()
	vim.fn.chdir(vim.fn.expand("%:p:h"))
	vim.notify("cd " .. vim.fn.getcwd(), vim.log.levels.INFO, {
		id = "vim.fn.chdir",
		title = "Set CWD",
        timeout = 2000
	})
end, { desc = "set working directory to buffer's directory", silent = false })


-- highlights
keymap("n", "<leader>h", "<cmd>nohlsearch<CR>", { desc = "clear search highlights", silent = false })

-- Change key map for mark
keymap("n", "'", "<Nop>", { desc = "unmap defalut mark", silent = false })
keymap("n", "`", "m", { desc = "set mark", silent = false })
keymap("n", "~", "'", { desc = "go to mark", silent = false })

-- Find and Replace
keymap("n", "<A-r>", ":%s/", { desc = "find and replace in file", silent = false })
keymap("v", "<A-r>", ":s/", { desc = "find and replace in selection", silent = false })

-- Close split window or close buffer
keymap("n", "q", function() vim.api.nvim_buf_delete(0, { force = true }) end, { desc = "close buffer", silent = false })
keymap("n", "s", "<cmd>w!<CR>", { desc = "save buffer", silent = false })

-- Close and Save all
keymap("n", "<C-q>", "<cmd>qa!<CR>", { desc = "quit all", silent = false })
keymap("n", "<C-s>", "<cmd>wa!<CR>", { desc = "save all", silent = false })

-- Better paste
keymap("v", "p", '"_dP', { desc = "paste without yanking", silent = false })

-- Macros
keymap("n", "<S-q>", "q", { desc = "record macro", silent = false })

-- Stay in indent mode
keymap("v", "<", "<gv", { desc = "indent left", silent = false })
keymap("v", ">", ">gv", { desc = "indent right", silent = false })
