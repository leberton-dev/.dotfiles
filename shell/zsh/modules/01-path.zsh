#!/usr/bin/env zsh

add_dir_to_path() {
	local dir_path="$1"
	[[ -d "$dir_path" ]] && path+=("$dir_path")
}

load_zsh_script() {
	local file_path="$1"
	[[ -f "$file_path" ]] && source "$file_path"
}

add_dir_to_path "$HOME/.local/bin"
add_dir_to_path "/opt/nvim-linux-x86_64/bin"
add_dir_to_path "$HOME/go/bin"
add_dir_to_path "$HOME/.cargo/bin"

if [[ $IS_42 -eq 1 ]]; then
	add_dir_to_path "$HOME/.brew/bin"
	load_zsh_script "$HOME/.brewconfig.zsh"
fi

export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"

typeset -aU path
