local gh = require("utils").gh

-- IntelliJ equivalent: Ctrl+Shift+A (Find Action). Press <leader> and wait.
vim.pack.add { gh "folke/which-key.nvim" }

require("which-key").setup {
	preset = "modern",
}

-- Group labels so the leader menu reads like IntelliJ menus.
-- (buffer-local maps like 'gd', 'gra', '<leader>th' show up automatically)
require("which-key").add {
	{ "<leader>f", group = "[F]ind" },
	{ "<leader>b", group = "[B]uffer" },
	{ "<leader>c", group = "[C]ode" },
	{ "<leader>d", group = "[D]ebug" },
	{ "<leader>t", group = "[T]oggle" },
	{ "<leader>n", group = "[N]avigation" },
	{ "<leader>r", group = "[R]un" },
}
