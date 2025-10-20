# Path Configuration
export PATH="$HOME/.local/bin:$PATH"
export PATH="/usr/local/bin:$PATH"

# Shell Integrations
eval "$(zoxide init zsh)"

# Default Programs
export EDITOR="code"
export BROWSER="chrome"

# Shell History Configuration
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoredups

# Source local exports if they exist (for machine-specific/sensitive config)
[[ -f "$HOME/.config/zsh/exports.local.zsh" ]] && source "$HOME/.config/zsh/exports.local.zsh"
