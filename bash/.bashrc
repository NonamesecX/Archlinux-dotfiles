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

# add commands immediately
shopt -s histappend

# Saves date and time
HISTTIMEFORMAT="%F %T "

# ignore duplicates
HISTCONTROL=ignoredups:erasedups

# records each command immediately
PROMPT_COMMAND="history -a; history -n"


source ~/.local/share/blesh/ble.sh


# Purple Hyprland Rice Prompt

PURPLE='\[\e[38;5;141m\]'
PURPLE2='\[\e[38;5;99m\]'
BLUE='\[\e[38;5;75m\]'
WHITE='\[\e[1;37m\]'
RESET='\[\e[0m\]'

PS1="${PURPLE} ${WHITE}\u${PURPLE2}@\h ${BLUE}\w\n${PURPLE}❯ ${RESET}"


# Fastfetch on terminal startup
fastfetch
