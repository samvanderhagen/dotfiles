#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
alias frsay='trans -sp fr'

# >>> Added by Spyder >>>
alias spyder=/home/samuel/.local/spyder-6/envs/spyder-runtime/bin/spyder
alias uninstall-spyder=/home/samuel/.local/spyder-6/uninstall-spyder.sh
# <<< Added by Spyder <<<
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
export PATH="$HOME/.local/bin:$PATH"
alias dot='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# Abrir apps gráficos e fechar o terminal automaticamente
_abrir_e_fechar() {
    setsid -f "$@" >/dev/null 2>&1 </dev/null
    exit
}
for app in brave obsidian claude-desktop nautilus pavucontrol blueman-manager; do
    eval "$app() { _abrir_e_fechar $app \"\$@\"; }"
done

# Launch ZapZap detached and close the terminal
zapzap() { setsid -f /usr/bin/zapzap "$@" >/dev/null 2>&1; exit; }

# Agentes de IA
alias cl='claude'
alias cx='codex'
alias gmi='gemini'
ai() { claude -p "$*"; }   # pergunta rápida: ai "como listo portas abertas?"
