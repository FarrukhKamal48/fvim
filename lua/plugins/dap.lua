vim.api.nvim_create_augroup("DapGroup", { clear = true })

local function navigate(args)
	local buffer = args.buf

	local wid = nil
	local win_ids = vim.api.nvim_list_wins() -- Get all window IDs
	for _, win_id in ipairs(win_ids) do
		local win_bufnr = vim.api.nvim_win_get_buf(win_id)
		if win_bufnr == buffer then
			wid = win_id
		end
	end

	if wid == nil then
		return
	end

	vim.schedule(function()
		if vim.api.nvim_win_is_valid(wid) then
			vim.api.nvim_set_current_win(wid)
		end
	end)
end

local function create_nav_options(name)
	return {
		group = "DapGroup",
		pattern = string.format("*%s*", name),
		callback = navigate,
	}
end

return {
	{
		"mfussenegger/nvim-dap",
        commit = "9e848e09a697ee95302a3ef2dd43fd6eb709e570",
		lazy = false,
		config = function()
			local dap = require("dap")
			dap.set_log_level("DEBUG")

			vim.keymap.set("n", "<leader>dy", dap.continue, { desc = "DAP: Continue" })
			vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "DAP: Toggle Breakpoint" })
            vim.keymap.set("n", "<leader>dc", dap.clear_breakpoints, { desc = "DAP: Clear All Breakpoints" })
			vim.keymap.set("n", "<leader>dB", function()
				dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
			end, { desc = "DAP: Set Conditional Breakpoint" })

            -- temporary debugging keys
			dap.listeners.after.event_initialized["my_keymaps"] = function()
				vim.keymap.set("n", "<leader>dt", dap.terminate, { desc = "DAP: Terminate Session" })
				vim.keymap.set("n", "<leader>du", dap.step_over, { desc = "DAP: Step Over" })
				vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "DAP: Step Into" })
				vim.keymap.set("n", "<leader>do", dap.step_out, { desc = "DAP: Step Out" })
			end
			-- Unmap them when the session terminates
			dap.listeners.before.event_terminated["my_keymaps"] = function()
				vim.keymap.del("n", "<leader>dt", dap.terminate)
				vim.keymap.del("n", "<leader>du", dap.step_over)
				vim.keymap.del("n", "<leader>di", dap.step_into)
				vim.keymap.del("n", "<leader>do", dap.step_out)
			end

			vim.fn.sign_define(
				"DapBreakpoint",
				{ text = "", texthl = "DiagnosticSignError", linehl = "", numhl = "" }
			)

			vim.fn.sign_define(
				"DapStopped",
				{ text = "", texthl = "DapStoppedCursorHL", linehl = "DapStoppedLineHL", numhl = "" }
			)
		end,
	},

	{
		"igorlfs/nvim-dap-view",
        commit = "440ec66c2b26470ec97cd4d6667cdd4b51cbc7cb",
		dependencies = { "mfussenegger/nvim-dap" },
		config = function()
			local dap = require("dap")
			local dapview = require("dap-view")
			dapview.setup({
				winbar = {
					sections = { "watches", "scopes", "breakpoints", "repl", "exceptions", "threads" },
					base_sections = {
						breakpoints = { label = "", keymap = "B" },
						scopes = { label = "", keymap = "S" },
						exceptions = { label = "", keymap = "E" },
						watches = { label = "", keymap = "W" },
						threads = { label = "", keymap = "T" },
						repl = { label = "", keymap = "R" },
						sessions = { label = "", keymap = "K" },
						console = { label = "", keymap = "C" },
					},
					controls = { enabled = true },
				},
				windows = {
					size = 0.6,
					position = "right",
					terminal = {
						size = 0.40,
						position = "left",
						hide = false,
					},
				},
			})

			vim.keymap.set("n", "<leader>dv", dapview.toggle, { desc = "toggle debug ui", silent = false })

			dap.listeners.before.launch.dapui_config = dapview.open
			dap.listeners.before.attach.dapui_config = dapview.open

			dap.listeners.before.event_terminated.dapui_config = dapview.close
			dap.listeners.before.event_exited.dapui_config = dapview.close
		end,
	},

	-- {
	-- 	"rcarriga/nvim-dap-ui",
	-- 	dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
	-- 	config = function()
	-- 		local dap = require("dap")
	-- 		local dapui = require("dapui")
	--
	-- 		vim.api.nvim_create_autocmd("BufEnter", {
	-- 			group = "DapGroup",
	-- 			pattern = "*dap-repl*",
	-- 			callback = function()
	-- 				vim.wo.wrap = true
	-- 			end,
	-- 		})
	--
	-- 		vim.api.nvim_create_autocmd("BufWinEnter", create_nav_options("dap-repl"))
	-- 		vim.api.nvim_create_autocmd("BufWinEnter", create_nav_options("DAP Watches"))
	--
	-- 		dapui.setup({
	-- 			expand_lines = true,
	-- 			icons = { expanded = "", collapsed = "", circular = "" },
	-- 			mappings = {
	-- 				-- Use a table to apply multiple mappings
	-- 				expand = { "<CR>", "<2-LeftMouse>" },
	-- 				open = "o",
	-- 				remove = "d",
	-- 				edit = "e",
	-- 				repl = "r",
	-- 				toggle = "t",
	-- 			},
	-- 			layouts = {
	-- 				{
	-- 					elements = {
	-- 						{ id = "scopes", size = 0.33 },
	-- 						{ id = "breakpoints", size = 0.17 },
	-- 						{ id = "stacks", size = 0.25 },
	-- 						{ id = "watches", size = 0.25 },
	-- 					},
	-- 					size = 0.33,
	-- 					position = "right",
	-- 				},
	-- 				{
	-- 					elements = {
	-- 						{ id = "repl", size = 0.45 },
	-- 						{ id = "console", size = 0.55 },
	-- 					},
	-- 					size = 0.27,
	-- 					position = "bottom",
	-- 				},
	-- 			},
	-- 			floating = {
	-- 				max_height = 0.9,
	-- 				max_width = 0.5, -- Floats will be treated as percentage of your screen.
	-- 				border = vim.g.border_chars, -- Border style. Can be 'single', 'double' or 'rounded'
	-- 				mappings = {
	-- 					close = { "q", "<Esc>" },
	-- 				},
	-- 			},
	-- 		})
	--
	-- 		vim.keymap.set("n", "<leader>du", function()
	-- 			dapui.toggle()
	-- 		end, { desc = "toggle debug ui", silent = false })
	--
	-- 		dap.listeners.before.event_terminated.dapui_config = function()
	-- 			dapui.close()
	-- 		end
	-- 		dap.listeners.before.event_exited.dapui_config = function()
	-- 			dapui.close()
	-- 		end
	--
	-- 		dap.listeners.after.event_output.dapui_config = function(_, body)
	-- 			if body.category == "console" then
	-- 				dapui.eval(body.output) -- Sends stdout/stderr to Console
	-- 			end
	-- 		end
	-- 	end,
	-- },

	{
		"jay-babu/mason-nvim-dap.nvim",
        commit = "9a10e096703966335bd5c46c8c875d5b0690dade",
		dependencies = {
			"williamboman/mason.nvim",
			"mfussenegger/nvim-dap",
			"neovim/nvim-lspconfig",
		},
		config = function()
			require("mason-nvim-dap").setup({
				ensure_installed = {
					"delve",
					"codelldb",
				},
				automatic_installation = true,
				handlers = {
					function(config)
						require("mason-nvim-dap").default_setup(config)
					end,
					delve = function(config)
						table.insert(config.configurations, 1, {
							args = function()
								return vim.split(vim.fn.input("args> "), " ")
							end,
							type = "delve",
							name = "file",
							request = "launch",
							program = "${file}",
							outputMode = "remote",
						})
						table.insert(config.configurations, 1, {
							args = function()
								return vim.split(vim.fn.input("args> "), " ")
							end,
							type = "delve",
							name = "file args",
							request = "launch",
							program = "${file}",
							outputMode = "remote",
						})
						require("mason-nvim-dap").default_setup(config)
					end,
				},
			})
		end,
	},
}
