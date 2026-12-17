local gh = require("utils").gh

-- "sticky lines" — while scrolling, the class/method signature
-- you're inside stays visible at the top of the window.
vim.pack.add { gh "nvim-treesitter/nvim-treesitter-context" }

-- NOTE: must load after plugins.treesitter (order in plugins/init.lua)
require("treesitter-context").setup {
	max_lines = 3, -- show up to 3 ancestors (outer class + method, etc.)
}
