-- ==========================
-- Opções gerais
-- ==========================

local opt = vim.opt

-- =========================
-- Interface
-- =========================

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.showmode = false

-- =========================
-- Indentação
-- =========================

opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- =========================
-- Busca
-- =========================

opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true

-- =========================
-- Comportamento
-- =========================

opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

-- =========================
-- Clipboard
-- =========================

opt.clipboard = "unnamedplus"
