# ===========================
# Zsh config
# ===========================

ZSH_CONFIG="$HOME/.config/zsh"

# Completion
source "$ZSH_CONFIG/completion.zsh"

# Histórico
source "$ZSH_CONFIG/history.zsh"

# Prompt
source "$ZSH_CONFIG/prompt.zsh"

# Autosuggestions
source "$ZSH_CONFIG/autosuggestions.zsh"

# Aliases
source "$ZSH_CONFIG/aliases.zsh"

# Variáveis de ambiente
source "$ZSH_CONFIG/env.zsh"

# Zoxide
eval "$(zoxide init zsh)"

# Highlighting (sempre por último)
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ===========================
# Cores do Syntax Highlighting
# ===========================

ZSH_HIGHLIGHT_STYLES[command]='fg=#39c5bb'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#5eead4'
ZSH_HIGHLIGHT_STYLES[function]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#5ea1ff'
ZSH_HIGHLIGHT_STYLES[path]='fg=#f9e2af'
