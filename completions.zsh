# Enable the completion system
autoload -Uz compinit && compinit

# Case-insensitive matching (git<TAB> matches Git, GIT, etc.)
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Visual menu when multiple options exist
zstyle ':completion:*' menu select

# Group completions by type
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'

_openproject() {
    local projects=(fp sp)
    compadd -a projects
}

compdef _openproject cdproject

_switch_project() {
    local projects=($(find $PROJECTS_DIR -maxdepth 1 -type d -exec basename {} \; | grep -v "^projects$"))
    compadd -a projects
}
compdef _switch_project switch_project