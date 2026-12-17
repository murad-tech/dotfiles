local gh = require("utils").gh

-- vertical indent guides, visible by default
vim.pack.add { gh "lukas-reineke/indent-blankline.nvim" }

require("ibl").setup({
	exclude = {
		filetypes = {
			"help",
			"neo-tree",
			"TelescopePrompt",
			"trouble",
			"toggleterm",
		},
	},
})
