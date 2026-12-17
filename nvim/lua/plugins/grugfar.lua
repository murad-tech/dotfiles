local gh = require("utils").gh

-- Replace in Files (search & rewrite across the workspace)
vim.pack.add { gh "MagicDuck/grug-far.nvim" }

require("grug-far").setup({})

-- <leader>sr = [S]earch & [R]eplace in files, prefilled with the word under cursor
vim.keymap.set("n", "<leader>sr", function()
	require("grug-far").open({
		prefills = { search = vim.fn.expand("<cword>") },
	})
end, { desc = "Search and [R]eplace in files" })
