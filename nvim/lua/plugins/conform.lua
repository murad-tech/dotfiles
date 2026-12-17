local gh = require("utils").gh

-- format on save + Cmd+Alt+L manual format
vim.pack.add { gh "stevearc/conform.nvim" }

-- Formatter binaries are installed by mason-tool-installer (see lsp.lua)
require("conform").setup {
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "ruff" },
		javascript = { "prettierd", "prettier", stop_after_first = true },
		javascriptreact = { "prettierd", "prettier", stop_after_first = true },
		typescript = { "prettierd", "prettier", stop_after_first = true },
		typescriptreact = { "prettierd", "prettier", stop_after_first = true },
		json = { "prettierd", "prettier", stop_after_first = true },
		yaml = { "prettierd", "prettier", stop_after_first = true },
		html = { "prettierd", "prettier", stop_after_first = true },
		css = { "prettierd", "prettier", stop_after_first = true },
		markdown = { "prettierd", "prettier", stop_after_first = true },
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback", -- Java: no conform formatter; falls back to jdtls
	},
}

-- Cmd+Alt+L → <leader>cf = [C]ode [F]ormat
vim.keymap.set({ "n", "x" }, "<leader>cf", function()
	require("conform").format { async = true, lsp_format = "fallback" }
end, { desc = "Code [F]ormat" })
