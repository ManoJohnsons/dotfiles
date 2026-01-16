# 🌸 Dotfiles – Arch Linux

Este repositório contém meus **dotfiles pessoais** para Arch Linux, focados em:
- Terminal moderno e produtivo
- UI/UX consistente
- Ferramentas rápidas para desenvolvimento
- Configuração simples via symlinks

O setup é centrado em **Kitty + Tmux + Neovim + Zsh + Yazi**, com tema **Catppuccin (Mocha)**.

👉 [Read this README in English](README.en.md)

---

## 🧩 Ferramentas incluídas

- **Terminal:** Kitty
- **Shell:** Zsh
  - zsh-autosuggestions
  - zsh-syntax-highlighting
  - zsh-completions
- **Editor:** Neovim (Lazy.nvim + LSP + Treesitter)
- **Multiplexador:** Tmux
- **File Manager:** Yazi
- **UI do terminal:**
  - Fastfetch
  - Cava
- **CLI tools modernos:**
  - eza (ls)
  - bat (cat)
  - ripgrep (grep)
  - fd (find)
  - zoxide (cd)
  - dust (du)

---

## 🚀 Instalação

> ⚠️ Este instalador é **exclusivo para Arch Linux**.

### 1. Clonar o repositório

```bash
git clone https://github.com/ManoJohnsons/dotfiles.git
cd dotfiles
```

### 2. Executar o instalador

```bash
chmod +x install.sh
./install.sh
```

O script irá:

- Instalar os pacotes necessários via pacman
- Criar backups de configs existentes (.bak)
- Criar symlinks em ~/.config
- Definir o Zsh como shell padrão
- Rebuildar o cache de temas do bat

---

## 🖼 Screenshots

Veja alguns screenshots do setup:

![Yazi](screenshots/yazi.png)
![Kitty, tmux, NeoVim, cava e btop](screenshots/kitty+tmux+nvim+cava+btop.png)
![Kitty, fastfetch e cava](screenshots/kitty+fastfetch+cava.png)

---

## ℹ️ Observações

- Após a instalação, reinicie o terminal ou faça logout/login
- Ao abrir o Neovim pela primeira vez, os plugins serão instalados automaticamente
- Algumas funcionalidades do Neovim (LSP) podem exigir Node.js ou Python

---

## 📜 Licença

Uso pessoal. Sinta-se à vontade para se inspirar ou adaptar.

