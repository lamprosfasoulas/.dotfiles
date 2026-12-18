# Notification when a command ends, without wrapping it:
#   make build; notify               -> "✅ Done" / "❌ Failed (2)" · make build · 3m12s
#   make build; notify "image ready" -> same title, your message
# Reads the exit status ($?) and, from the history entry, the command line and when it started.
# Use `;`, not `&&` (that would notify on success only). The sending is done by ~/.local/bin/notify (scripts use it).
notify() {
    local rc=$? num started line took title body
    read -r num started line <<< "$(HISTTIMEFORMAT='%s ' builtin history 1)"
    line=${line%;*notify*}
    [ $rc -eq 0 ] && title="✅ Done" || title="❌ Failed ($rc)"
    body=${*:-$line}
    if [[ $started =~ ^[0-9]+$ ]]; then
        took=$((EPOCHSECONDS - started))
        body+=" · $((took / 60))m$((took % 60))s"
    fi
    command notify -t "$title" "$body"
    return $rc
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
