# 🌸 Dotfiles – Arch Linux

This repository contains my **personal dotfiles** for Arch Linux, focused on:
- A modern and productive terminal
- Consistent UI/UX
- Fast development tools
- Simple setup using symlinks

The setup is centered around **Kitty + Tmux + Neovim + Zsh + Yazi**, using the **Catppuccin (Mocha)** theme.

👉 [Leia este README em Português](README.md)

---

## 🧩 Included tools

- **Terminal:** Kitty
- **Shell:** Zsh
  - zsh-autosuggestions
  - zsh-syntax-highlighting
  - zsh-completions
- **Editor:** Neovim (Lazy.nvim + LSP + Treesitter)
- **Multiplexer:** Tmux
- **File Manager:** Yazi
- **Terminal UI:**
  - Fastfetch
  - Cava
- **Modern CLI tools:**
  - eza (ls)
  - bat (cat)
  - ripgrep (grep)
  - fd (find)
  - zoxide (cd)
  - dust (du)

---

## 🚀 Installation

> ⚠️ This installer is **Arch Linux only**.

### 1. Clone the repository

```bash
git clone https://github.com/ManoJohnsons/dotfiles.git
cd dotfiles
```

### 2. Run the installer

```bash
chmod +x install.sh
./install.sh
```

The script will:

- Install required packages via pacman
- Backup existing configs (.bak)
- Create symlinks in ~/.config
- Set Zsh as the default shell
- Rebuild the bat theme cache

---

## 🖼 Screenshots

Check some screenshots of the setup:

![Yazi](screenshots/yazi.png)
![Kitty, tmux, NeoVim, cava e btop](screenshots/kitty+tmux+nvim+cava+btop.png)
![Kitty, fastfetch e cava](screenshots/kitty+fastfetch+cava.png)

---

## ℹ️ Notes

- Restart your terminal or log out/in after installation
- On first Neovim launch, plugins will be installed automatically
- Some Neovim features (LSP) may require Node.js or Python

---

## 📜 License

Personal use. Feel free to take inspiration or adapt.

