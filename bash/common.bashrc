alias sudo='sudo '

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ip='ip --color=auto'

alias l='ls -lh'
alias ll='ls -lha'

cdgr() {
    local root
    if root=$(git rev-parse --show-toplevel); then
        local root_unix=$(cygpath -u "$root")
        cd "$root_unix"
    fi
}

gc() {
    if (( $# > 0 )); then
        message="${@: -1}"
        rest=("${@:1:$#-1}")
    else
        echo "Not enough arguments: at least a message should be provided"
        return 1
    fi
    git commit -m "$message" "${rest[@]}"
}

gpssu() {
    git push --set-upstream origin "$(git branch --show-current)" "$@"
}

gsq() {
    git reset --soft "$1"
    gc "$2"
}

alias gca='git commit --amend'
alias gcane='git commit --amend --no-edit'
alias gs='git status'
alias gf='git fetch'
alias gps='git push'
alias gsw='git switch'
alias gswc='git switch -c'
alias gpsa='git remote | xargs -I{} git push {}'
alias gpl='git pull'
alias gl='git log'
alias glo='git log --oneline'
alias glp="git log '--pretty=tformat:%C(yellow)%h %Cblue%an %ah %Cgreen%cn %ch %Cred%d%n%s'"
alias ga='git add '
alias gal='git add --all'
alias gbl='git branch --all'
alias gbc='git branch -c'
alias gbd='git branch -d'
alias gbdd='git branch -D'

alias df-install="$DOTFILES_DIR/install.sh && source ~/.bashrc && source ~/user.bashrc"
alias df-resource='source ~/.bashrc && source ~/user.bashrc'
