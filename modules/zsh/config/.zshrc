function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

zstyle ':completion:*' menu select
zmodload zsh/complist

bindkey -v
alias td='tmux detach'
alias ta='tmux attach -t'
alias trs='tmux rename-session'
alias ga='git add'
alias gc='git commit'
alias gp='git push'

[[ "$(uname -s)" == "Linux" ]] && alias open='xdg-open'

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

fastfetch
