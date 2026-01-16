-- ==========================
-- Keymaps
-- ==========================

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Leader
vim.g.mapleader = " "
vim.g.maploaclleader = " "

-- =========================
-- Básico
-- =========================

-- Salvar
map("n", "<leader>w", "<cmd>w<cr>", opts)

-- Sair
map("n", "<leader>q", "<cmd>q<cr>", opts)

-- Sair (de todas as janelas do editor) sem salvar
map("n", "<leader>Q", "<cmd>qa!<cr>", opts)

-- =========================
-- Janelas
-- =========================

-- Navegação
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- =========================
-- Qualidade de vida
-- =========================

-- Limpar busca
map("n", "<leader>h", "<cmd>nohlsearch<cr>", opts)

-- Manter seleção ao indentar
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)
