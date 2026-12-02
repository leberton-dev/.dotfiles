#!/usr/bin/env zsh

for module in "$HOME"/.dotfiles/shell/zsh/modules/*.zsh; do
	if [[ -r "$module" ]]; then
		source "$module"
	fi
done

eval "$(starship init zsh)"

[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
