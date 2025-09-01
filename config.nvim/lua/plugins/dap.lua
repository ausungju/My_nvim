return {
	{
		"mfussenegger/nvim-dap",
		lazy = true,
		dependencies = {
			"rcarriga/nvim-dap-ui",
		},
		config = function()
			local dap = require("dap")
			local dap_ui = require("dapui")

			-- dap-ui 설정
			dap_ui.setup()

			-- 예시 어댑터 및 설정 (C++ 기준)
			dap.adapters.cpp = {
				type = 'executable',
				command = 'lldb-vscode', -- lldb 설치 필요
				name = "lldb"
			}

			dap.configurations.cpp = {
				{
					name = "Launch",
					type = "cpp",
					request = "launch",
					program = function()
						return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
					end,
					cwd = '${workspaceFolder}',
					stopOnEntry = false,
				},
			}

			-- 키맵핑 예시
			vim.api.nvim_set_keymap('n', '<leader>db', '<cmd>lua require("dap").toggle_breakpoint()<CR>', { noremap = true, silent = true })
			vim.api.nvim_set_keymap('n', '<leader>dc', '<cmd>lua require("dap").continue()<CR>', { noremap = true, silent = true })
			vim.api.nvim_set_keymap('n', '<leader>di', '<cmd>lua require("dap").step_into()<CR>', { noremap = true, silent = true })
			vim.api.nvim_set_keymap('n', '<leader>do', '<cmd>lua require("dap").step_over()<CR>', { noremap = true, silent = true })

			-- dap 이벤트에 따라 dap-ui 자동 오픈/종료 설정
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dap_ui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dap_ui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dap_ui.close()
			end
		end,
	}
}
