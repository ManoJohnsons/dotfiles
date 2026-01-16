local function mode_ptbr()
	local mode = vim.api.nvim_get_mode().mode
	local map = {
		n = "NORMAL",
		i = "INSERÇÃO",
		v = "VISUAL",
		V = "VISUAL LINHA",
		["␖"] = "VISUAL BLOCO",
		R = "SUBSTITUIR",
		c = "COMANDO",
		t = "TERMINAL",
	}
	return map[mode] or mode
end

local function progress_ptbr_fmt(str)
	if str == "Top" then
		return "TOPO"
	elseif str == "Bot" then
		return "FIM"
	elseif str == "All" then
		return "TUDO"
	else
		return str -- Porcentagem continua igual (ex: 42%)
	end
end

return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local colors = {
			bg = "#0b0f14",
			bg_alt = "#10151c",
			fg = "#cdd6df",
			fg_dim = "#9aa4b2",
			cyan = "#39c5bb",
			cyan_soft = "#5eead4",
			yellow = "#f9e2af",
			red = "#f38ba8",
		}

		local theme = {
			normal = {
				a = { fg = colors.bg, bg = colors.cyan, gui = "bold" },
				b = { fg = colors.fg, bg = colors.bg_alt },
				c = { fg = colors.fg_dim, bg = colors.bg },
			},
			insert = {
				a = { fg = colors.bg, bg = colors.cyan_soft, gui = "bold" },
			},
			visual = {
				a = { fg = colors.bg, bg = colors.yellow, gui = "bold" },
			},
			replace = {
				a = { fg = colors.bg, bg = colors.red, gui = "bold" },
			},
			inactive = {
				a = { fg = colors.fg_dim, bg = colors.bg },
				b = { fg = colors.fg_dim, bg = colors.bg },
				c = { fg = colors.fg_dim, bg = colors.bg },
			},
		}
		require("lualine").setup({
			options = {
				theme = theme,
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
				globalstatus = true,
				disabled_filetypes = { "dashboard", "alpha" },
			},

			sections = {
				lualine_a = { mode_ptbr },
				lualine_c = {
					{
						"filename",
						symbols = {
							modified = " ●",
							readonly = " ",
							unnamed = "[Sem Nome]",
						},
					},
				},
				lualine_x = {
					"encoding",
					"filetype",
				},
				lualine_y = {
					{
						"progress",
						fmt = progress_ptbr_fmt,
					},
				},
				lualine_z = { "location" },
			},

			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { "filename" },
				lualine_x = { "location" },
				lualine_y = {},
				lualine_z = {},
			},
		})
	end,
}
