#!/usr/bin/env zsh

bindkey -v

if [[ -n "$SCRIPTS" && -f "$SCRIPTS/utils/tmux-sessionizer" ]]; then
	_tmux_sessionizer() {
		zle -I
		"$SCRIPTS/utils/tmux-sessionizer" </dev/tty
		zle reset-prompt
	}
	zle -N _tmux_sessionizer
	bindkey -M viins '^f' _tmux_sessionizer
	bindkey -M vicmd '^f' _tmux_sessionizer
fi

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

for keymap in viins vicmd; do
	bindkey -M $keymap '^[[A' up-line-or-beginning-search
	bindkey -M $keymap '^[[OA' up-line-or-beginning-search
	bindkey -M $keymap '^[[B' down-line-or-beginning-search
	bindkey -M $keymap '^[[OB' down-line-or-beginning-search
done

bindkey -M vicmd 'k' up-line-or-beginning-search
bindkey -M vicmd 'j' down-line-or-beginning-search
