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
	local keymap = vim.keymap.set

	keymap(
		"n",
		"<leader>c",
		"<cmd>lua require('Comment.api').toggle.linewise.current()<CR>",
		{ desc = "Comment: toggle comment", silent = false }
	)
	keymap(
		"x",
		"<leader>c",
		"<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>",
		{ desc = "Comment: toggle comment", silent = false }
	)
end

return M
