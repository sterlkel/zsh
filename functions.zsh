# List all aliases with descriptions
alias-list() {
  alias | sort | sed 's/=/\t/' \
    | awk -F'\t' '
      {
        name=$1
        cmd=$2
        printf "\033[1;32m%-20s\033[0m %s\n", name, cmd
      }'
}

# Search aliases with fzf (optional keyword for initial query)
alias-search() {
    local query="${1:-}"
    local selection=$(alias | sort | sed 's/=/\t/' | \
        awk -F'\t' '{printf "\033[1;32m%-20s\033[0m %s\n", $1, $2}' | \
        fzf --ansi \
            --query="$query" \
            --preview='echo {2..}' \
            --preview-window=right:50%:wrap \
            --header='Select an alias to insert into command line')

    if [[ -n $selection ]]; then
        # Strip ANSI codes and get the first field (alias name)
        local alias_name=$(echo "$selection" | sed 's/\x1b\[[0-9;]*m//g' | awk '{print $1}')
        print -z "$alias_name "
    fi
}

edit_config() {
    $EDITOR "$CONFIG_DIR/$1.zsh"
}

edit_config_fzf() {
    local file=$(ls "$CONFIG_DIR"/*.zsh 2>/dev/null | fzf --preview 'bat --color=always --style=numbers --theme=ansi {}' --header='Select a config file to edit')
    [[ -n $file ]] && $EDITOR "$file"
}

list_config() {
    ls "$CONFIG_DIR"/*.zsh 2>/dev/null | xargs -n1 basename
}

mkcd() { mkdir -p "$1" && cd "$1"; } # Make directory and cd into it

# Say you have this function:
cdproject() {
    if [ -z "$1" ]; then
        # No argument provided, go to base
        cd "$PROJECTS_DIR/FinancialPortfolio"
    elif [ "$1" = "fp" ]; then
        # Special case: fp -> FinancialPortfolio
        cd "$PROJECTS_DIR/FinancialPortfolio"
    elif ["$1" = "sp" ]; then
        # Special case: sp -> SomeProject
        cd "$PROJECTS_DIR/sterling-portfolio"
    else
        echo "Unknown project: $1"
    fi
}

# Function to switch between projects
switch_project() {
    cd "$PROJECTS_DIR/$1"
    code .
}

status() {
    echo "📍 $(pwd)"
    echo "🌿 $(git branch --show-current 2>/dev/null || echo 'No git repo')"
    echo "📅 $(date)"
}

f() {
    local file=$(find . -type f | fzf --preview 'bat --color=always {}')
    [[ -n $file ]] && $EDITOR "$file"
}

fkill() {
    # Match what zsh's kill completion shows: processes from current terminal session
    local selection=$(ps -o pid,comm,args | sed 1d | fzf -m)
    if [[ -n $selection ]]; then
        local pid=$(echo $selection | awk '{print $1}')
        echo $pid | xargs kill -${1:-9}
        echo "\nKilled process(es):"
        echo "$selection"
    fi
}

extract() {
    if [[ -f $1 ]]; then
        case $1 in
            *.tar.bz2)   tar xjf $1     ;;
            *.tar.gz)    tar xzf $1     ;;
            *.bz2)       bunzip2 $1     ;;
            *.rar)       unrar e $1     ;;
            *.gz)        gunzip $1      ;;
            *.tar)       tar xf $1      ;;
            *.tbz2)      tar xjf $1     ;;
            *.tgz)       tar xzf $1     ;;
            *.zip)       unzip $1       ;;
            *.Z)         uncompress $1  ;;
            *.7z)        7z x $1        ;;
            *)           echo "'$1' cannot be extracted" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# Save clipboard contents to a new file in current directory
cliptofile() {
    # Prompt for filename
    echo -n "Enter filename (without extension): "
    read filename

    # Prompt for extension
    echo "Select file extension:"
    echo "1) .md (markdown)"
    echo "2) .txt (text)"
    echo "3) Custom"
    echo -n "Choice (1-3): "
    read ext_choice

    case $ext_choice in
        1) ext=".md" ;;
        2) ext=".txt" ;;
        3)
            echo -n "Enter custom extension (with dot): "
            read ext
            ;;
        *)
            echo "Invalid choice, using .txt"
            ext=".txt"
            ;;
    esac

    # Create full filepath
    filepath="${filename}${ext}"

    # Get clipboard and save to file
    pbpaste > "$filepath"

    # Confirm
    echo "Clipboard saved to: $filepath"
}