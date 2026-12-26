#!/bin/zsh
# Adapted from kitty's zsh integration, © Kovid Goyal (GPL-3.0).
# Modified by b1nhack on 2026-12-26.
# https://github.com/kovidgoyal/kitty/blob/master/shell-integration/zsh/kitty-integration

[[ -o interactive ]] || return 0
((${+functions[_zsh_title_update]})) && return 0

builtin typeset -g ZSH_TITLE_VERSION=0.1.0 ZSH_TITLE_FD

# Keep title updates independent of stdout and close the descriptor on exec.
{
	builtin zmodload zsh/system && {
		{ [[ -n ${TTY-} ]] && builtin sysopen -o cloexec -wu ZSH_TITLE_FD -- "$TTY"; } ||
			builtin sysopen -o cloexec -wu ZSH_TITLE_FD -- /dev/tty
	}
} 2>/dev/null || ZSH_TITLE_FD=1

_zsh_title_update() {
	builtin emulate -L zsh
	[[ $ZSH_TITLE_FD != 1 || -t 1 ]] || return 0

	# preexec passes the command line; precmd passes no arguments.
	local title
	if (($#)); then
		title=${(V)1}
	else
		title=${(%):-%(4~|…/%3~|%~)}
	fi
	# OSC 0 also resets the icon title, which WezTerm prefers after NeoMutt sets it.
	builtin print -rnu "$ZSH_TITLE_FD" -- $'\e]0;'"$title"$'\a' 2>/dev/null || return 0
}

builtin typeset -ag precmd_functions preexec_functions
precmd_functions+=(_zsh_title_update)
preexec_functions+=(_zsh_title_update)

zsh-title-unload() {
	builtin emulate -L zsh
	# Replace the unload command's title before removing the prompt hook.
	_zsh_title_update
	precmd_functions=("${(@)precmd_functions:#_zsh_title_update}")
	preexec_functions=("${(@)preexec_functions:#_zsh_title_update}")
	((ZSH_TITLE_FD > 2)) && builtin exec {ZSH_TITLE_FD}>&-
	builtin unfunction _zsh_title_update zsh-title-unload
	builtin unset ZSH_TITLE_FD ZSH_TITLE_VERSION
}
