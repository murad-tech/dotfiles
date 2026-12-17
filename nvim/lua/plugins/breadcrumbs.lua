local gh = require("utils").gh

-- the navigation bar above the editor showing
-- Class > Method > cursor position, and the popup to jump to any level of it.
vim.pack.add {
	gh "SmiteshP/nvim-navic", -- breadcrumb trail in the winbar
	gh "SmiteshP/nvim-navbuddy", -- popup: jump to any symbol in the trail
	-- dependencies
	gh "nvim-tree/nvim-web-devicons",
}

require("nvim-navic").setup {}
require("nvim-navbuddy").setup {}

-- Only pay the winbar line for buffers that actually have breadcrumbs.
local navic = require "nvim-navic"
local function update_winbar()
	if navic.is_available() then
		vim.wo.winbar = '%{%v:lua.require("nvim-navic").get_location()%}'
	else
		vim.wo.winbar = ""
	end
end

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("breadcrumbs-lsp-attach", { clear = true }),
	callback = function(event)
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if client and client:supports_method("textDocument/documentSymbol", event.buf) then
			navic.attach(client, event.buf)
			require("nvim-navbuddy").attach(client, event.buf)
			-- jump through the navigation bar
			vim.keymap.set("n", "<leader>nb", function()
				require("nvim-navbuddy").open()
			end, { buffer = event.buf, desc = "[N]avigation [B]ar (jump to symbol)" })
		end
		update_winbar()
	end,
})

vim.api.nvim_create_autocmd("BufEnter", {
	group = vim.api.nvim_create_augroup("breadcrumbs-winbar", { clear = true }),
	callback = update_winbar,
})
