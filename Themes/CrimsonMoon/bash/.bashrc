#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
#PS1='[\u@\h \W]\$ '

# Better bash history

HISTSIZE=100000
HISTFILESIZE=200000

HISTFILE=~/.bash_history

# adiciona comandos imediatamente
shopt -s histappend

# salva data e hora
HISTTIMEFORMAT="%F %T "

# ignora duplicados
HISTCONTROL=ignoredups:erasedups

# grava cada comando imediatamente
PROMPT_COMMAND="history -a; history -n"


source ~/.local/share/blesh/ble.sh


# Crimson Red Rice Prompt

RED='\[\e[38;2;255;0;45m\]'
GOLD='\[\e[38;2;255;209;138m\]'
CREAM='\[\e[38;2;255;241;230m\]'
CORAL='\[\e[38;2;255;154;145m\]'
RESET='\[\e[0m\]'

PS1="${RED} ${RED}\u${CREAM}@\h ${CORAL}\w\n${RED}❯ ${RESET}"

# Fastfetch on terminal startup
fastfetch
