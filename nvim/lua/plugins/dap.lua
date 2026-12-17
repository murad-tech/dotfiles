local gh = require("utils").gh

vim.pack.add {
	gh "mfussenegger/nvim-dap",
	gh "rcarriga/nvim-dap-ui",
	gh "theHamsta/nvim-dap-virtual-text",
	-- dependencies
	gh "nvim-neotest/nvim-nio", -- dap-ui dependency
	gh "mfussenegger/nvim-jdtls", -- only used for its jdtls <-> dap glue
}

local dap = require "dap"
local dapui = require "dapui"

dapui.setup {}
require("nvim-dap-virtual-text").setup {}

-- IntelliJ: variable/stack UI opens on session start, closes when done
dap.listeners.after.event_initialized["dapui_config"] = function()
	dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
	dapui.close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
	dapui.close()
end

-- jdtls hosts the debug adapter (java-debug jar from `init_options.bundles`
-- inside lsp.lua). Discovers main classes on demand for the java adapter.
require("jdtls.dap").setup_dap()

-- One "Debug current file" config per open Java project. jdtls.dap's
-- enrichment fills mainClass + classpaths from the buffer under the cursor
-- at launch time, matching IntelliJ's "debug which is open in this file".
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("dap-java", { clear = true }),
	callback = function(event)
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if not (client and client.name == "jdtls") then
			return
		end

		local configs = dap.configurations.java or {}
		local name = "Debug current file"
		local exists = vim.iter(configs):any(function(c)
			return c.name == name and c.cwd == client.config.root_dir
		end)
		if not exists then
			table.insert(configs, 1, {
				name = name,
				type = "java",
				request = "launch",
				cwd = client.config.root_dir,
			})
		end
		dap.configurations.java = configs
	end,
})

-- IntelliJ parity: Ctrl+F8 break, F9 run/resume (continue), F8 step over,
-- F7 step into, Shift+F8 step out
-- map with vim.keymap.set to keep which-key labels readable
local opts = { noremap = true, silent = true }
local function dbg(pattern, action)
	vim.keymap.set("n", pattern, action, opts)
end

dbg("<leader>dc", dap.continue) -- start new session / resume paused one
dbg("<leader>db", dap.toggle_breakpoint)
dbg("<leader>dC", dap.clear_breakpoints)
dbg("<leader>do", dap.step_over)
dbg("<leader>di", dap.step_into)
dbg("<leader>dO", dap.step_out)
dbg("<leader>dQ", dap.terminate)
dbg("<leader>du", function()
	dapui.toggle {}
end)

-- Java buffers: IntelliJ's debug arrow equivalent, quick launch of the main
-- class of the current file
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("dap-java-maps", { clear = true }),
	callback = function(event)
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if not (client and client.name == "jdtls") then
			return
		end

		vim.keymap.set("n", "<leader>dj", function()
			require("jdtls.dap").setup_dap_main_class_configs { verbose = true }
			require("dap").continue()
		end, { buffer = event.buf, desc = "Launch main class configs, then continue" })
	end,
})
