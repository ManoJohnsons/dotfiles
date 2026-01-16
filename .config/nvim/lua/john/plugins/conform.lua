return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	config = function()
		require("conform").setup({
			-- Mapear linguagens → formatters
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "isort", "black" },
				java = { "google-java-format" },
				cs = { "csharpier" },
			},

			-- Format on save
			format_on_save = {
				timeout_ms = 1000,
				lsp_fallback = true,
			},
		})
	end,
}
