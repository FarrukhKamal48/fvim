local M = {
	"numToStr/Comment.nvim",
	commit = "e30b7f2008e52442154b66f7c519bfd2f1e32acb",
	dependencies = {
		{
			"JoosepAlviste/nvim-ts-context-commentstring",
			commit = "6141a40173c6efa98242dc951ed4b6f892c97027",
		},
	},
}

function M.config()

	require("Comment").setup({
		---Add a space b/w comment and the line
		padding = true,
		---Whether the cursor should stay at its position
		sticky = true,
		---Lines to be ignored while (un)comment
		ignore = nil,
		---LHS of toggle mappings in NORMAL mode
		toggler = {
			---Line-comment toggle keymap
			line = "gcc",
			---Block-comment toggle keymap
			block = "gbc",
		},
		---LHS of operator-pending mappings in NORMAL and VISUAL mode
		opleader = {
			---Line-comment keymap
			line = "gc",
			---Block-comment keymap
			block = "gb",
		},
		---LHS of extra mappings
		extra = {
			---Add comment on the line above
			above = "gcO",
			---Add comment on the line below
			below = "gco",
			---Add comment at the end of line
			eol = "gcA",
		},
		---Enable keybindings
		---NOTE: If given `false` then the plugin won't create any mappings
		mappings = {
			---Operator-pending mapping; `gcc` `gbc` `gc[count]{motion}` `gb[count]{motion}`
			basic = true,
			---Extra mapping; `gco`, `gcO`, `gcA`
			extra = true,
		},
		---Function to call before (un)comment
		pre_hook = nil,
		---Function to call after (un)comment
		post_hook = nil,
	})

	-- local keymap = vim.keymap.set
	--
	-- keymap(
	-- 	"n",
	-- 	"<leader>c",
	-- 	"<cmd>lua require('Comment.api').toggle.linewise.current()<CR>",
	-- 	{ desc = "Comment: toggle comment", silent = false }
	-- )
	-- keymap(
	-- 	"x",
	-- 	"<leader>c",
	-- 	"<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>",
	-- 	{ desc = "Comment: toggle comment", silent = false }
	-- )
end

return M
