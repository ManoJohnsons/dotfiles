return {
	"nvim-tree/nvim-tree.lua",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	config = function()
		-- Desativa netrw (recomendado pelo plugin)
		vim.g.loaded_netrw = 1
		vim.g.loaded_netrwPlugin = 1

		require("nvim-tree").setup({
			view = {
				width = 30,
				side = "left",
			},

			renderer = {
				highlight_git = true,
				icons = {
					show = {
						git = true,
						folder = true,
						file = true,
						folder_arrow = true,
					},
				},
			},

			filters = {
				dotfiles = false,
			},

			git = {
				enable = true,
			},

			actions = {
				open_file = {
					quit_on_open = false,
				},
			},
		})

		-- Keymaps
		vim.keymap.set("n", "<leader>e", ":NvimTreeOpen<CR>", {
			desc = "Abrir NvimTree",
		})

		vim.keymap.set("n", "<leader>ee", function()
			if vim.bo.filetype == "NvimTree" then
				vim.cmd("wincmd p")
			else
				vim.cmd("NvimTreeFocus")
			end
		end, { desc = "Troca foco entre o arquivo e o NvimTree" })

		vim.keymap.set("n", "<leader>ec", ":NvimTreeClose<CR>", {
			desc = "Fechar NvimTree",
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "NvimTree",
			callback = function()
				vim.keymap.set("n", "<leader>eq", ":NvimTreeClose<CR>", {
					buffer = true,
					desc = "Fechar painel do NvimTree",
				})
			end,
		})
	end,
}
