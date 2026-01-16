# =========================
# Aliases
# =========================

# === ls -> eza ===
alias ls="eza --icons --group-directories-first"
alias ll="eza -lah --icons --git"
alias la="eza -a --icons"
alias lt="eza --tree --level=2 --icons"

# === grep -> ripgrep ===
alias grep="rg"

# === cd -> zoxide ===
alias cd="z"

# === cat -> bat ===
alias cat="bat --paging=never"
alias less="bat"

# === du -> dust ===
alias du="dust"

# === ps -> procs ===
alias ps="procs"

# === Segurança ===
alias rm="rm -i"
alias cp="cp -i"
alias mv="mv -i"
