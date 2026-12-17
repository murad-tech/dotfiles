local gh = require("utils").gh

vim.pack.add({
	gh("nvim-lualine/lualine.nvim"),
	-- dependencies
	gh("nvim-tree/nvim-web-devicons"),
})

require("lualine").setup({
	options = {
		theme = "auto", -- follows the colorscheme (gruvbox)
		globalstatus = true, -- single statusline across splits
		component_separators = "|",
		section_separators = { left = "", right = "" },
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch" },
		lualine_c = { { "filename", path = 1 } },
		lualine_x = { "diagnostics", "filetype" },
		lualine_y = { "progress" },
		lualine_z = { "location" },
	},
})
