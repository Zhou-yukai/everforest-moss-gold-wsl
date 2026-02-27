[[ -o interactive ]] || return


# ---- Optional banner (fastfetch/motd) ----
: ${ZSH_SHOW_BANNER:=1}
if (( ZSH_SHOW_BANNER )); then
  clear
  command -v fastfetch >/dev/null 2>&1 && fastfetch || true
  echo ""
 # 使用绿色背景黑字，形成强烈对比
echo -e "\e[48;5;6m\e[38;5;0m  ACADEMIC MODE \e[0m\e[38;5;6m\e[48;5;2m\e[38;5;0m SYSTEM LOG \e[0m\e[38;5;2m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\e[0m"
  echo ""
  command -v run-parts  >/dev/null 2>&1 && run-parts /etc/update-motd.d/ 2>/dev/null || true
fi


# ---- Powerlevel10k instant prompt (keep near top) ----
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ---- Oh My Zsh ----
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
  git
  fzf
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

# ---- History / options ----
setopt AUTO_CD
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt SHARE_HISTORY
HISTSIZE=10000
SAVEHIST=10000
HISTFILE="$HOME/.zsh_history"

# ---- Completion UI ----
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# ---- fzf integration (interactive keybindings) ----
[[ -f ~/.fzf.zsh ]] && source ~/.fzf.zsh

# ---- Aliases (sync bash habits) ----
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

alias lg='lazygit'
alias y='yazi'

# Safe "python" convenience:
# Prefer installing python-is-python3, but if not available, alias python->python3 for interactive use.
if ! command -v python >/dev/null 2>&1 && command -v python3 >/dev/null 2>&1; then
  alias python='python3'
fi

# ---- Powerlevel10k config ----
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# ---- Local overrides ----
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

true