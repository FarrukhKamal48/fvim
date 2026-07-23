return {
	{
		"MeanderingProgrammer/render-markdown.nvim",
		commit = "f422cb5c6855f150e2ddcfaf44e7157b98b34f6a",
		event = "BufReadPost",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		---@module 'render-markdown'
		---@type render.md.UserConfig
		opts = {
			render_modes = { "n", "c", "t" },
		},
	},
	{
		"brianhuster/live-preview.nvim",
		commit = "a30e54e51e7480d7060c8c8185f2a963ad3518b4",
		event = "BufReadPost",
		dependencies = {
			"ibhagwan/fzf-lua",
		},
	},
	{
		"iamcco/markdown-preview.nvim",
		commit = "a923f5fc5ba36a3b17e289dc35dc17f66d0548ee",
		event = "BufReadPost",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		build = "cd app && npm install",
		init = function()
			vim.g.mkdp_filetypes = { "markdown" }
		end,
		ft = { "markdown" },
	},
}
