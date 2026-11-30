#!/usr/bin/env zsh

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias ~="cd ~"

alias vim="nvim"
alias ll="ls -la"
alias grep="grep --color=auto"

if command -v bat &>/dev/null; then
	alias cat="bat"
fi
