local gh = require("utils").gh

vim.pack.add { gh "j-hui/fidget.nvim" }
require("fidget").setup {}

--  This function gets run when an LSP attaches to a particular buffer.
--    That is to say, every time a new file is opened that is associated with
--    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
--    function will be executed to configure the current buffer
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
	callback = function(event)
		local map = function(keys, func, desc, mode)
			mode = mode or "n"
			vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
		end

		-- Rename the variable under your cursor.
		map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")

		-- Execute a code action, usually your cursor needs to be on top of an error
		-- or a suggestion from your LSP for this to activate.
		map("gra", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })

		-- WARN: This is not Goto Definition, this is Goto Declaration.
		--  For example, in C this would take you to the header.
		map("grD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

		map("gd", vim.lsp.buf.definition, "[G]oto [D]efinition")
		map("gi", vim.lsp.buf.implementation, "[G]oto [I]mplementation")
		map("gr", vim.lsp.buf.references, "[G]oto [R]eferences")
		map("gy", vim.lsp.buf.type_definition, "[G]oto T[y]pe Definition")

		-- The following two autocommands are used to highlight references of the
		-- word under your cursor when your cursor rests there for a little while.
		--    See `:help CursorHold` for information about when this is executed
		--
		-- When you move your cursor, the highlights will be cleared (the second autocommand).
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if client and client:supports_method("textDocument/documentHighlight", event.buf) then
			local highlight_augroup = vim.api.nvim_create_augroup("kickstart-lsp-highlight", { clear = false })
			vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
				buffer = event.buf,
				group = highlight_augroup,
				callback = vim.lsp.buf.document_highlight,
			})

			vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
				buffer = event.buf,
				group = highlight_augroup,
				callback = vim.lsp.buf.clear_references,
			})

			vim.api.nvim_create_autocmd("LspDetach", {
				group = vim.api.nvim_create_augroup("kickstart-lsp-detach", { clear = true }),
				callback = function(event2)
					vim.lsp.buf.clear_references()
					vim.api.nvim_clear_autocmds { group = "kickstart-lsp-highlight", buffer = event2.buf }
				end,
			})
		end

		-- The following code creates a keymap to toggle inlay hints in your
		-- code, if the language server you are using supports them
		--
		-- This may be unwanted, since they displace some of your code
		if client and client:supports_method("textDocument/inlayHint", event.buf) then
			map("<leader>th", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
			end, "[T]oggle Inlay [H]ints")
		end
	end,
})

-- Enable the following language servers
--  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
--  See `:help lsp-config` for information about keys and how to configure
---@type table<string, vim.lsp.Config>
-- jars handed to jdtls at startup so it can host the Java debug adapter
-- (nvim-dap talks to jdtls, jdtls talks to the debug adapter in-process)
local function mason_pkg_jars(pkg, glob)
	return vim.fn.glob((vim.fn.stdpath("data") .. "/mason/packages/" .. pkg) .. "/" .. glob, true, true)
end

local java_debug_bundles = {}
vim.list_extend(java_debug_bundles, mason_pkg_jars("java-debug-adapter", "**/com.microsoft.java.debug.plugin-*.jar"))
vim.list_extend(java_debug_bundles, mason_pkg_jars("java-test", "**/com.microsoft.java.test.*.jar"))

local lombok_jar = vim.fn.stdpath("data") .. "/mason/packages/jdtls/lombok.jar"

local servers = {
	-- clangd = {},
	-- gopls = {},
	pyright = {},
	tsc = {},

	stylua = {}, -- Used to format Lua code

	-- Special Lua Config, as recommended by neovim help docs
	lua_ls = {
		on_init = function(client)
			client.server_capabilities.documentFormattingProvider = false -- Disable formatting (formatting is done by stylua)

			if client.workspace_folders then
				local path = client.workspace_folders[1].name
				if
					path ~= vim.fn.stdpath "config"
					and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
				then
					return
				end
			end

			local current_settings = client.config.settings --[[@as lspconfig.settings.lua_ls]]
			client.config.settings.Lua = vim.tbl_deep_extend("force", current_settings.Lua, {
				runtime = {
					version = "LuaJIT",
					path = { "lua/?.lua", "lua/?/init.lua" },
				},
				workspace = {
					checkThirdParty = false,
					-- NOTE: this is a lot slower and will cause issues when working on your own configuration.
					--  See https://github.com/neovim/nvim-lspconfig/issues/3189
					library = vim.api.nvim_get_runtime_file("", true),
				},
			})
		end,
		---@type lspconfig.settings.lua_ls
		settings = {
			Lua = {
				format = { enable = false }, -- Disable formatting (formatting is done by stylua)
			},
		},
	},

	jdtls = {
		-- mason's jdtls requires Java 21+ to run the server itself;
		cmd = {
			"env",
			"JAVA_HOME=" .. vim.env.HOME .. "/.sdkman/candidates/java/21.0.0.0+35-open",
			"jdtls",
			-- Lombok generates getters/setters at compile time; without this agent
			-- jdtls flags every Lombok-generated method as undefined
			"--jvm-arg=-javaagent:" .. lombok_jar,
		},
		init_options = {
			bundles = java_debug_bundles, -- vscode-java extension jars (debug + tests)
		},
		settings = {
			java = {
				project = {
					-- plain (no build tool) layout: one source root = project root,
					-- packages are the top-level folders
					sourcePaths = { "." },
				},
			},
		},
	},
}

vim.pack.add {
	gh "neovim/nvim-lspconfig",
	gh "mason-org/mason.nvim",
	gh "mason-org/mason-lspconfig.nvim",
	gh "WhoIsSethDaniel/mason-tool-installer.nvim",
}

-- Automatically install LSPs and related tools to stdpath for Neovim
require("mason").setup {}

-- Translates between nvim-lspconfig server names and mason.nvim package names (e.g. lua_ls <-> lua-language-server)
require("mason-lspconfig").setup {
	automatic_enable = false, -- Change this to true if you want to automatically enable servers that are installed manually (e.g. via :Mason / :MasonInstall)
}

-- Ensure the servers and tools above are installed
--
-- To check the current status of installed tools and/or manually install
-- other tools, you can run
--    :Mason
--
-- You can press `g?` for help in this menu.
local ensure_installed = vim.tbl_keys(servers or {})
vim.list_extend(ensure_installed, {
	-- You can add other tools here that you want Mason to install
	"prettierd", -- TS/JS/JSON/YAML/... formatter (used by conform.nvim)
	"ruff", -- Python formatter (used by conform.nvim)
	"java-debug-adapter", -- Java debug adapter, hosted inside jdtls (see init_options.bundles)
	"java-test", -- Java test runner (JUnit + TestNG), same mechanism
})

require("mason-tool-installer").setup { ensure_installed = ensure_installed }

for name, server in pairs(servers) do
	vim.lsp.config(name, server)
	vim.lsp.enable(name)
end
