return {
	"goolord/alpha-nvim",
	event = "VimEnter",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		dashboard.section.header.val = {
			"⣿⡇⢿⣿⣿⣿⣶⣭⡍⣉⠛⠩⣋⣉⣉⢄⣴⣾⣿⣿⣿⣿⣇⣿⣿⣿⣿⣿⣿⣿⡈⡹⣿⣿⡿⣯⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡀⠂⡑⠸⣧⠹⢟⣩⢴⣫⣷⢿⣷⡿⣣⢣⠆⢠",
			"⣿⡇⠸⣿⣿⣿⣿⠃⡢⣵⣿⣿⣿⣿⢣⣾⣻⢦⣿⣿⣿⣿⢻⣿⣿⣿⣿⣿⣿⣿⣿⣄⠝⣿⣿⣷⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣆⡀⠡⠹⡎⢿⣿⣛⣿⣵⣿⠿⢕⣵⡟⠐⣸",
			"⣿⠤⡇⢿⣿⣿⠇⢘⣼⣿⣿⣿⣿⡿⣿⡟⣫⣿⣿⢟⣿⣿⢸⡟⣿⣿⣿⠟⣟⢿⣿⣟⡄⢠⠸⢿⣿⣿⣿⣿⣧⡿⣿⣿⣿⣿⣿⣿⣿⣧⠀⢃⠸⠸⣿⣿⣿⠿⢃⣤⣿⡿⢀⢠⡟",
			"⣿⠏⣰⢣⣄⢁⣶⣟⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡗⣾⢏⣾⣿⣹⣮⢻⢿⣿⣿⣿⢿⣓⠈⢈⢘⣋⠛⢻⠿⣿⣿⣷⢿⣿⣿⣹⣿⡟⢿⣧⢦⠀⡆⡘⠿⠏⠃⠠⣂⡶⢋⡴⣿",
			"⣿⡇⣿⢸⠏⢼⣿⣹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⣾⢏⣾⢃⠹⣿⣿⣷⣿⣿⣿⣿⣿⣿⡎⡘⡾⣿⢿⣮⣟⢷⣯⣽⡣⢿⣿⡟⢟⣼⣽⣿⣎⣿⠁⠄⠤⠤⠶⢛⣩⣴⣫⣾⣿",
			"⣸⣷⠸⡜⠘⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢯⡾⢋⣻⠍⣼⠇⣿⣿⣿⣿⣿⣿⣿⣿⣿⡧⠸⣋⠁⠈⠘⡙⠟⢖⡅⣭⣹⣶⣟⢻⣵⡿⣿⣿⣞⣆⠚⣟⣿⣿⣯⣷⣿⣿⣿⣿",
			"⣅⢻⡆⠃⢶⣿⣿⣿⣿⣿⣿⣿⡿⣿⣻⣯⢟⠕⣫⣶⣿⠏⣰⣿⢱⣿⣿⣿⣿⣿⣿⣿⣿⣿⠠⠎⠁⡂⠸⢷⣤⣅⠋⠠⣈⠁⠛⢛⢸⣿⣿⣽⣿⣆⠙⡎⠹⡽⣿⣿⣿⣿⣿⣿⣿",
			"⣭⡹⡟⢸⢸⣿⣷⣿⣿⣿⣿⣿⣿⢿⣿⡞⣵⣿⣿⡿⣫⣿⣿⠯⣟⡎⣿⣿⣿⣿⣿⣿⣿⠃⠀⡠⢀⣡⣤⣄⡈⢿⣿⠂⣀⡌⣾⣿⣼⣿⣿⣽⣿⣿⡀⡘⠡⣧⢿⣿⣿⣿⣿⣿⣿",
			"⣷⣆⡁⡏⢸⣿⣿⢹⣿⣿⣿⣿⣿⣞⣯⣾⣿⡿⠊⢙⡫⠭⠍⣪⡻⠇⣿⣿⣿⣿⡿⣁⡿⢠⡆⠆⢸⣏⢄⡿⡇⢈⠿⠹⣽⠇⣿⣯⣿⣿⣿⣻⣿⣿⡇⣷⠀⢿⣼⣿⣿⣿⣿⣿⣿",
			"⣿⣿⠀⢷⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⠛⢋⡥⠂⣐⣤⠆⢠⠀⠀⠍⢷⣿⣿⣿⢯⣿⡼⣡⣿⣿⣧⣄⡟⣛⣍⣠⣬⣻⣿⣿⢀⣿⢿⣿⣿⣟⣿⣿⣿⠇⣿⠀⢸⣿⣿⣿⣿⣿⣿⣿",
			"⣟⡏⢱⠘⢸⣿⣿⣿⠻⣿⣿⣿⣿⣿⣷⡒⠉⠰⣟⠋⢀⣴⣚⢢⡑⣮⣿⣿⠯⡺⣻⣼⣿⣿⣿⣿⣿⣷⣿⣟⣿⣟⣿⣿⠣⣶⢷⣿⣿⣿⢫⣿⡟⣼⠃⠏⢠⢐⣿⣿⣿⣿⣿⣿⣿",
			"⣡⡜⣼⠐⢸⡟⡇⣿⣧⢻⡿⣿⣿⣿⡿⠁⡌⠹⣾⠁⢺⣿⣼⣼⢳⣿⡿⣣⣴⣿⡟⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⠛⣑⢴⣱⣿⣿⡿⣫⣿⢹⣻⡟⢰⡖⠃⣼⢽⣿⣿⣿⣿⣿⠃",
			"⣿⡟⢹⠘⡘⣧⠇⠰⡻⣧⠻⣞⢿⣿⣁⣢⣴⡐⠛⠷⣤⡍⡿⡶⢟⣩⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⣿⣻⣿⣵⣿⡿⣿⣿⣿⠏⢰⡿⡑⢠⢴⣞⣷⣿⣿⣿⣿⡿⠃⢀",
			"⣿⡸⡄⣷⢸⡌⠇⢹⣌⢿⣮⡳⡈⡳⣕⢽⣻⡻⠷⢰⢠⠟⢛⢋⣼⠿⡿⣴⣿⣿⣿⣿⡁⢶⡙⢿⣿⣿⣿⣿⣿⣿⣿⣿⡷⠸⣟⠏⠀⣚⣤⠟⣡⣾⢹⠀⡈⣷⣻⣿⡿⠀⠠⢣⣿",
			"⣿⣷⡳⡌⠷⣅⡌⠌⣿⣌⢻⣿⣶⡁⠈⠳⣍⢛⣿⢸⡆⠽⠷⠟⣣⣴⢣⠏⢸⣿⣿⣿⣧⣘⠽⣸⣿⣿⣿⣿⣿⣿⣿⠏⢠⣆⠹⢷⡄⢥⡶⣞⣿⣯⡞⢠⡷⢸⣟⣯⡥⠤⢥⣟⣿",
			"⣿⣿⣿⣿⣿⣿⣿⣮⢳⡌⠛⠛⠁⠛⣿⣿⣶⡌⣿⢸⣽⠒⣿⡇⠊⣼⣿⣧⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠋⣴⡆⢹⡞⣿⣿⣮⣿⣷⣶⣦⣤⣤⠀⢠⣶⣿⣿⣿⣿⣿⣿⣿⣿",
			"⣿⣿⣿⣿⣿⣿⣿⣿⣷⣽⣓⣶⣛⡶⣤⣍⣉⠁⡟⣾⡿⠀⢸⡇⢰⣿⡿⡘⠻⠿⢿⣿⣿⣿⣿⣿⣿⣿⠿⢁⣴⣿⣷⡄⠙⣿⡿⣿⣿⣿⣻⡴⢛⣡⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿",
			"⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⠉⣙⡡⠘⢣⣿⣷⢀⣿⢳⣿⡟⠀⠇⣺⢿⡶⡄⢀⣀⣉⣉⡩⣰⣾⣿⡿⠟⣉⣥⣤⡄⢹⣞⡽⠛⢁⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿",
			"⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢷⠏⠀⣷⣶⢶⡇⣸⣿⠇⣠⣿⡟⢀⣾⣠⡼⣳⣿⣿⣿⣜⣦⠘⣿⠟⣡⣶⣿⣿⣿⣿⡿⠿⣡⣴⣿⣿⣿⣿⣧⠘⣿⣾⢧⡙⣿⣿⣿⣿⣿⣿⣿⣿",
			"",
			"                           Neovim",
		}

		dashboard.section.header.opts = {
			hl = "AlphaHeader",
			position = "center",
		}

		dashboard.section.buttons.val = {
			dashboard.button("f", "󰈞  Find File", ":Telescope find_files<CR>"),
			dashboard.button("n", "  New File", ":ene <BAR> startinsert <CR>"),
			dashboard.button("r", "󰄉  Recent Files", ":Telescope oldfiles<CR>"),
			dashboard.button("g", "󰊄  Find Text", ":Telescope live_grep<CR>"),
			dashboard.button("q", "󰗼  Quit", ":qa<CR>"),
		}

		dashboard.config.layout = {
			{ type = "padding", val = 3 },
			dashboard.section.header,
			{ type = "padding", val = 2 },
			dashboard.section.buttons,
			{ type = "padding", val = 1 },
		}

		vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#39c5bb" })
		vim.api.nvim_set_hl(0, "AlphaButtons", { fg = "#cdd6df" })
		vim.api.nvim_set_hl(0, "AlphaShortcut", { fg = "#5eead4" })
		vim.api.nvim_set_hl(0, "AlphaFooter", { fg = "#9aa4b2" })

		alpha.setup(dashboard.config)
	end,
}
