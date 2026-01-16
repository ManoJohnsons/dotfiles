#!/usr/bin/env bash

set -e

# ===========================
# Dotfiles Installer
# *** Arch Linux ***
# ===========================

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"

echo "🌸 Installing dotfiles from: $DOTFILES_DIR"
echo

# ---------------------------
# Helpers
# ---------------------------
info() {
    echo -e "\033[1;36m[INFO]\033[0m $1"
}

warn() {
	echo -e "\033[1;33m[WARN]\033[0m $1"
}

success() {
	echo -e "\033[1;32m[DONE]\033[0m $1"
}

# ---------------------------
# Check OS
# ---------------------------
if ! command -v pacman &>/dev/null; then
	warn "This installer is intended for Arch Linux."
	exit 1
fi

# ---------------------------
# Install packages
# ---------------------------
info "Installing required packages..."

sudo pacman -S --needed --noconfirm \
    kitty \
	neovim \
    nodejs \
    npm \
	tmux \
	zsh \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    zsh-completions \
	yazi \
	fastfetch \
	cava \
	ripgrep \
	fd \
	eza \
	bat \
	zoxide \
	dust \
	mpv \
	imv \
	zathura \
	git \
	unzip \
	wget

success "Packages installed"

# ---------------------------
# Create config directories
# ---------------------------
info "Creating config directories..."

mkdir -p "$CONFIG_DIR"

success "Config directories ready"

# ---------------------------
# Symlink configs
# ---------------------------
info "Linking dotfiles..."

link() {
	local src="$DOTFILES_DIR/$1"
	local dest="$CONFIG_DIR/$1"

	if [ -e "$dest" ] || [ -L "$dest" ]; then
		warn "Backing up existing $dest → $dest.bak"
		mv "$dest" "$dest.bak"
	fi

	ln -s "$src" "$dest"
	success "Linked $1"
}

link kitty
link nvim
link tmux
link yazi
link fastfetch
link cava
link zsh

# ---------------------------
# Zsh setup
# ---------------------------
info "Setting Zsh as default shell..."

if [[ "$SHELL" != *"zsh" ]]; then
	chsh -s "$(which zsh)"
	success "Zsh set as default shell (relogin required)"
else
	info "Zsh already set as default shell"
fi

# ---------------------------
# Bat theme cache
# ---------------------------
info "Rebuilding bat cache..."

if command -v bat &>/dev/null; then
	mkdir -p "$(bat --config-dir)/themes"
	bat cache --build
	success "Bat cache rebuilt"
fi

# ---------------------------
# Final message
# ---------------------------
echo
success "Dotfiles installed successfully ✨"
echo
echo "➡ Restart your terminal or log out/in to apply everything."
echo "➡ Open Neovim and let plugins install."
echo
echo "🎶 Enjoy your Arch Linux terminal setup!"
