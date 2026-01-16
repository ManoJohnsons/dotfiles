-- =========================
-- PYTHON (pyright)
-- =========================
vim.lsp.config("pyright", {
	filetypes = { "python" },
	settings = {
		python = {
			analysis = {
				typeCheckingMode = "basic",
				autoSearchPaths = true,
				useLibraryCodeForTypes = true,
			},
		},
	},
})

-- =========================
-- LUA (lua_ls)
-- =========================
vim.lsp.config("lua_ls", {
	filetypes = { "lua" },
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				checkThirdParty = false,
				library = {
					vim.env.VIMRUNTIME,
				},
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

-- =========================
-- JAVA (jdtls)
-- =========================
vim.lsp.config("jdtls", {
	filetypes = { "java" },
})

-- =========================
-- C# (omnisharp)
-- =========================
vim.lsp.config("omnisharp", {
	filetypes = { "cs" },
})

-- =========================
-- ATIVA TODOS OS SERVIDORES
-- =========================
vim.lsp.enable({
	"pyright",
	"lua_ls",
	"jdtls",
	"omnisharp",
})
