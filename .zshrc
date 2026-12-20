# History
HISTSIZE=100000
SAVEHIST=100000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS

# Plugins
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Preferences
export LS_COLORS="$(vivid generate nord)"
for k in command builtin alias function hashed-command precommand reserved-word suffix-alias global-alias; do
    ZSH_HIGHLIGHT_STYLES[$k]='fg=none'
done
ZSH_HIGHLIGHT_STYLES[default]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=cyan'
ZSH_HIGHLIGHT_STYLES[path]='fg=cyan,underline'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=cyan,underline'

# Completion
autoload -Uz compinit
compinit
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
typeset -U path
path+=(/usr/local/sbin /usr/sbin /sbin)

# Prompt
setopt PROMPT_SUBST
autoload -Uz add-zsh-hook vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats ' (%b)'
zstyle ':vcs_info:git:*' actionformats ' (%b|%a)'
add-zsh-hook precmd vcs_info
PROMPT='%F{10}%n%f@%m %F{green}%~%f${vcs_info_msg_0_}%(?.. %F{red}[%?]%f)%(!.#.$) '

# Key bindings
bindkey '^[[1;5D' backward-word # C + <-
bindkey '^[[1;5C' forward-word  # C + ->

# Aliases
alias clip="xsel --clipboard --input"
alias tmux-clip="tmux load-buffer -w -"
alias ls="ls --color=auto"
alias ll="ls -lh --color=auto"
