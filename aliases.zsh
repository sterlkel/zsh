# base
alias cd='z'
alias ls='eza'
alias ll="eza -la" # Long listing format with details
alias lt='eza -la --sort=modified'  # Sort by date modified
alias tree='eza --tree --level=2' # Tree view up to 2 levels
alias reload="source ~/.zshrc && echo 'Shell config reloaded'"
alias h='history'
alias c='clear'
alias e='exit'
alias aliases='alias-list'  # List all aliases
# file operations
alias ..="cd .."
alias ...="cd ../.."
alias ~='cd ~'
alias cp='cp -i'                    # Confirm before overwriting
alias mv='mv -i'                    # Confirm before overwriting
alias rm='rm -i'                    # Confirm before deleting
alias mkdir='mkdir -p'              # Create parent directories
alias du='du -h'                    # Human readable file sizes
alias count='find . -type f | wc -l'  # Count files in director
alias copypath="pwd | pbcopy"
alias copydir="basename \$(pwd) | pbcopy"
alias copyrelpath='echo "${PWD/#$HOME/~}" | pbcopy'
# file search
alias ff='fd'                       # Find files by name
alias ffa='fd -H'                   # Find all files (including hidden)
alias ffe='fd -e'                   # Find files by extension (usage: ffe js)
# general
alias top-commands='history | awk "{print \$2}" | sort | uniq -c | sort -rn | head -20' # Show most used commands
alias cat='bat'
alias less='bat'
# config
alias ea='edit_config aliases && reload'
alias ef='edit_config functions && reload'
alias ee='edit_config exports && reload'
alias ec='edit_config_fzf'
alias zshrc='$EDITOR ~/.zshrc'
alias grep='rg'
alias search='rg -i'  # Case insensitive search
# text search variants
alias searchcode='rg -t js -t ts -t jsx -t tsx -t py -t go -t rust -t java -t c -t cpp'  # Search in code files only
alias searchall='rg -uu'                           # Search all files including hidden and ignored
alias searchcontext='rg -C 3'                      # Search with 3 lines of context
alias searchfiles='rg -l'                          # Show only filenames with matches
# git
alias gs="git status"
alias ga="git add"
alias gc="git commit -m"
alias gp="git push"
alias gd="git diff"
alias gpl="git pull"    
alias gnb="git checkout -b"
alias gundo='git reset --soft HEAD~1'  # Undo last commit
alias gf='git fetch'
alias gstash='git stash'
# system
alias ip="curl ifconfig.me"  # Get your public IP
alias ports="lsof -i -P -n | grep LISTEN"  # See what's using ports
# Process management
alias psg='ps aux | grep'           # Find processes
alias ports='lsof -i'               # See what's using ports
alias listening='lsof -i -P | grep LISTEN'  # Just listening ports
alias diskinfo='df -h'              # Disk usage
alias cpuinfo='top -o cpu'          # CPU usage
# Node/npm shortcuts
alias ni='npm install'
alias nid='npm install --save-dev'
alias nig='npm install -g'
alias nr='npm run'
alias ns='npm start'
alias nt='npm test'
# DEV
alias openwebapp="open http://localhost:3000"
# Python
alias m="python manage.py"
alias activate="source venv/bin/activate"
# Claude
alias personalclaude="cd ~/Documents/Personal && claude"