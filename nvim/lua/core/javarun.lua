-- IntelliJ: the green arrow / Run panel for Java — runs the current file
-- in the bottom console and keeps the editor focused. Works on plain
-- (no build tool) multi-package layouts like dsa: sources start at root.
local M = {}

-- dedicated console instance, separate from the user's <C-\> terminal (id 1)
local JAVA_TERM_ID = 100
local CONSOLE_SIZE = 15

local function console()
	return require("toggleterm.terminal").get(JAVA_TERM_ID, true) -- even when window is closed
end

function M.toggle_console()
	require("toggleterm").toggle(JAVA_TERM_ID, CONSOLE_SIZE, nil, "horizontal")
end

function M.run()
	if vim.bo[0].filetype ~= "java" then
		vim.notify("Not a Java buffer", vim.log.levels.WARN)
		return
	end

	local file = vim.api.nvim_buf_get_name(0)
	if file == "" then
		vim.notify("Buffer is not a file on disk yet", vim.log.levels.WARN)
		return
	end
	vim.cmd "silent! write"

	-- plain java layout: packages start at the project root
	local dir = vim.fs.dirname(file)
	local root = vim.fs.root(dir, { ".git", ".idea" }) or dir

	-- fully qualified main class from the package declaration
	local base = vim.fs.basename(file):gsub("%.java$", "")
	local pkg = (vim.api.nvim_buf_get_lines(0, 0, 1, false)[1] or ""):match "^%s*package%s+([%w_%.]+)%s*;"
	local main = pkg and (pkg .. "." .. base) or base

	-- fresh build dir per run, wiped when the process exits
	local out = vim.fn.tempname()
	vim.fn.mkdir(out, "p")

	local esc = vim.fn.shellescape
	local shell = table.concat({
		("javac -d %s -sourcepath %s %s"):format(esc(out), esc(root), esc(file)),
		("java -cp %s %s"):format(esc(out), esc(main)),
		("rm -rf %s"):format(esc(out)),
	}, " && ")

	-- like IntelliJ's re-run: interrupt a previous run, wipe the console
	local term = console()
	if term then
		term:send("\3", true) -- raw Ctrl-C: SIGINT the previous run
		term:send("clear", true)
	end

	require("toggleterm").exec(shell, JAVA_TERM_ID, CONSOLE_SIZE, root, "horizontal")
end

return M
