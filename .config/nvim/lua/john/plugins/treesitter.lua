return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",

  opts = {
    ensure_installed = {
      "lua",
      "python",
      "java",
      "c_sharp",
    },

    -- Instalação síncrona é mais estável
    sync_install = false,
    auto_install = false,

    highlight = {
      enable = true,

      -- fallback para syntax.vim se necessário
      additional_vim_regex_highlighting = false,
    },

    indent = {
      enable = true,
    },
  },
}
