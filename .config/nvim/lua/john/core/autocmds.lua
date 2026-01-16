-- Transparência no Neovim
local function set_transparent_background()
  vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
  vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
  vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
  vim.api.nvim_set_hl(0, "LineNr", { bg = "none" })
  vim.api.nvim_set_hl(0, "CursorLineNr", { bg = "none" })
end

-- Aplicar sempre que o colorscheme mudar
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = set_transparent_background,
})

-- Aplicar imediatamente
set_transparent_background()

