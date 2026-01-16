return {
	require("john.plugins.treesitter"),
	require("john.plugins.colorscheme"),
	require("john.plugins.lualine"),
	require("john.plugins.nvim-cmp"),
	require("john.plugins.conform"),
	require("john.plugins.nvim-tree"),
	require("john.plugins.telescope"),
	require("john.plugins.dashboard"),
	unpack(require("john.plugins.lsp")),
}
