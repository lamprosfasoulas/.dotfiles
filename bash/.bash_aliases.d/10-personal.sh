notify(){
    local title="Ghostty"
    local message="$*"
    printf '\033Ptmux;\033\033]777;notify;%s;%s\033\\' "${title}" "${message}"
}

curljq() { curl "$@" | jq; }

alias vim=nvim
alias ivm=nvim

alias ff='firefox --new-tab'
alias ffp='firefox --private-window'

alias ls='gls --color=always'
alias ll='gls --color=always -la'

alias tmux='tmux -u'

alias flushdns="sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder"

alias calicoctl='calicoctl --allow-version-mismatch'
alias t='talosctl'
complete -o default -F __start_talosctl t

alias claude-personal='CLAUDE_CONFIG_DIR=~/.claude-personal claude'

alias authmail='pop -H $(pass authmail/server) -P $(pass authmail/port) -U $(pass authmail/username) -p $(pass authmail/password)'
