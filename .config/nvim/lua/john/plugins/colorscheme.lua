return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "mocha",
			transparent_background = true,
			term_colors = true,
			styles = {
				comments = { "italic" },
				conditionals = { "bold" },
				loops = {},
				functions = {},
				keywords = { "bold" },
				strings = {},
				variables = {},
				numbers = {},
				booleans = {},
				properties = {},
				types = {},
			},
			color_overrides = {
				mocha = {
					base = "#0b0f14", -- fundo
					mantle = "#10151c", -- fundo alternativo
					crust = "#0b0f14", -- bordas / fundo escuro
					text = "#cdd6df", -- texto principal
					overlay0 = "#9aa4b2", -- texto suave
					green = "#5eead4", -- secundário / destaque
					blue = "#39c5bb", -- destaque principal (Miku)
					red = "#f38ba8", -- erros
					yellow = "#f9e2af", -- avisos
					ui_cursorline = "#18202b", -- uma cor mais clara
					ui_pmenu_bg = "#101822", -- uma cor ainda mais clara
					ui_pmenu_sel = "#1a2332", -- uma cor mais ou menos clara
				},
			},
			highlight_overrides = {
				mocha = function(C)
					return {
						CursorLine = { bg = C.ui_cursorline },
						CursorLineNr = { fg = C.blue, style = { "bold" } },
						NormalFloat = { bg = C.mantle },
						FloatBorder = { fg = C.blue },
						StatusLine = { bg = C.base, fg = C.text },
						StatusLineNC = { bg = C.mantle, fg = C.overlay0 },
						VertSplit = { fg = C.mantle },

						-- === nvim-cmp / Autocomplete ===
						Pmenu = {
							bg = C.ui_pmenu_bg,
							fg = C.text,
						},
						PmenuSel = {
							bg = C.ui_pmenu_sel,
							fg = C.blue,
							style = { "bold" },
						},
						PmenuSbar = {
							bg = C.base,
						},
						PmenuThumb = {
							bg = C.blue,
						},

						-- Itens do cmp
						CmpItemAbbr = { fg = C.text },
						CmpItemAbbrMatch = {
							fg = C.green,
							style = { "bold" },
						},
						CmpItemKind = { fg = C.overlay0 },
						CmpItemMenu = {
							fg = C.overlay0,
							style = { "italic" },
						},
					}
				end,
			},
		})

		vim.cmd.colorscheme("catppuccin")
	end,
}
