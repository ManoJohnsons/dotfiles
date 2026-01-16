require("mason").setup()

require("mason-lspconfig").setup({
	ensure_installed = {
		"pyright", -- Python
		"lua_ls", -- Lua
		"jdtls", -- Java
		"omnisharp", -- C#
	},
})
