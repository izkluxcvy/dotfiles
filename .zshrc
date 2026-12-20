# History
HISTSIZE=100000
SAVEHIST=100000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS

# Completion
autoload -Uz compinit
compinit
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
typeset -U path
path+=(/usr/local/sbin /usr/sbin /sbin)

# Prompt
setopt PROMPT_SUBST
autoload -Uz add-zsh-hook vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats ' (%b)'
zstyle ':vcs_info:git:*' actionformats ' (%b|%a)'
add-zsh-hook precmd vcs_info
PROMPT='%F{green}%n%f@%m %F{green}%~%f${vcs_info_msg_0_}%(?.. %F{red}[%?]%f)%(!.#.>) '

# Key bindings
bindkey '^[[1;5D' backward-word # C + <-
bindkey '^[[1;5C' forward-word  # C + ->

# Aliases
alias clip="xsel --clipboard --input"
alias tmux-clip="tmux load-buffer -w -"
alias ls="ls --color=auto"
alias ll="ls -lh --color=auto"

# Preferences
export LS_COLORS="$(vivid generate nord)"

# Plugins
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
