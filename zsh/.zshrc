# ══════════════════════════════════════════════════════════════════
#  ~/.zshrc — CachyOS (Arch) Configuration
# ══════════════════════════════════════════════════════════════════

# ══════════════════════════════════════════════════════════════════
#  HISTORY
# ══════════════════════════════════════════════════════════════════
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt HIST_IGNORE_ALL_DUPS    # Remove older duplicate entries
setopt HIST_SAVE_NO_DUPS       # Don't write duplicates to history file
setopt HIST_IGNORE_SPACE       # Don't record commands starting with space
setopt HIST_REDUCE_BLANKS      # Remove superfluous blanks
setopt HIST_VERIFY             # Show expanded history before executing
setopt SHARE_HISTORY           # Share history between sessions (also appends immediately)
setopt EXTENDED_HISTORY        # Save timestamp and duration

# ══════════════════════════════════════════════════════════════════
#  ZSH OPTIONS
# ══════════════════════════════════════════════════════════════════
setopt AUTO_CD                 # cd by typing directory name
setopt AUTO_PUSHD              # Push old directory onto stack on cd
setopt PUSHD_IGNORE_DUPS       # Don't push duplicates onto stack
setopt CORRECT                 # Suggest corrections for mistyped commands
setopt INTERACTIVE_COMMENTS    # Allow # comments in interactive shell
setopt EXTENDED_GLOB           # Extended glob patterns
setopt NO_BEEP                 # Silence all bells

# ══════════════════════════════════════════════════════════════════
#  FASTFETCH
# ══════════════════════════════════════════════════════════════════
if command -v fastfetch &>/dev/null; then
  fastfetch
fi

# ══════════════════════════════════════════════════════════════════
#  COLORS — Rei palette (matches starship + fastfetch)
# ══════════════════════════════════════════════════════════════════
#  blue #89b4fa · purple #cba6f7 · cyan #89dceb · green #a6e3a1
#  red #f38ba8 · yellow #f9e2af · text #cdd6f4 · grey #6c7086

# Files: used by eza, ls and the completion menu
LS_COLORS="rs=0:di=1;38;2;137;180;250:ln=38;2;137;220;235:or=38;2;243;139;168:mi=38;2;243;139;168:ex=38;2;166;227;161:pi=38;2;249;226;175:so=38;2;203;166;247:bd=38;2;249;226;175:cd=38;2;249;226;175:su=38;2;243;139;168:sg=38;2;243;139;168:tw=1;38;2;137;180;250:ow=1;38;2;137;180;250:st=1;38;2;137;180;250"
() {
  local c e
  c='38;2;243;139;168'; for e in zip tar gz tgz xz zst bz2 7z rar; do LS_COLORS+=":*.$e=$c"; done   # archives
  c='38;2;203;166;247'; for e in png jpg jpeg gif webp svg; do LS_COLORS+=":*.$e=$c"; done        # images
  c='38;2;137;220;235'; for e in mp4 mkv webm mp3 flac ogg; do LS_COLORS+=":*.$e=$c"; done       # media
}
export LS_COLORS

# eza extras: dates purple, sizes green, owner/group yellow and cyan
export EZA_COLORS="da=38;2;203;166;247:sn=38;2;166;227;161:sb=38;2;166;227;161:uu=38;2;249;226;175:un=38;2;137;220;235:gu=38;2;249;226;175:gn=38;2;137;220;235"

# man pages: bold = blue, underline = green, search/status bar = purple
export LESS_TERMCAP_md=$'\e[1;38;2;137;180;250m'
export LESS_TERMCAP_us=$'\e[4;38;2;166;227;161m'
export LESS_TERMCAP_so=$'\e[38;2;30;30;46;48;2;203;166;247m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'

# "Did you mean...?" prompt (from CORRECT)
SPROMPT='zsh: correct %F{#f38ba8}%R%f to %F{#a6e3a1}%r%f [nyae]? '

# ══════════════════════════════════════════════════════════════════
#  COMPLETION
# ══════════════════════════════════════════════════════════════════
autoload -Uz compinit
compinit

# Completion styling
zstyle ':completion:*' menu select                          # Arrow-key menu
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'        # Case-insensitive matching
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}" 'ma=38;2;30;30;46;48;2;203;166;247'  # Colors + purple selection
zstyle ':completion:*' group-name ''                       # Group completions
zstyle ':completion:*:descriptions' format '%F{#cba6f7}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{#f38ba8}No matches: %d%f'
zstyle ':completion:*' rehash true                         # Auto-find new executables

# ══════════════════════════════════════════════════════════════════
#  PLUGINS
#  (syntax highlighting is loaded at the very end of this file)
# ══════════════════════════════════════════════════════════════════

# ── Autosuggestions ──────────────────────────────────────────────
if [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
elif [[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

ZSH_AUTOSUGGEST_STRATEGY=(history completion)   # Use both history and completion
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'    # Grey suggestions

# ══════════════════════════════════════════════════════════════════
#  KEY BINDINGS
# ══════════════════════════════════════════════════════════════════
bindkey -e                                    # Emacs keybindings

# Navigation (literal sequences, plus terminfo ones that kitty actually sends inside zsh)
bindkey '^[[1;5C' forward-word               # Ctrl+Right
bindkey '^[[1;5D' backward-word              # Ctrl+Left
bindkey '^[[H'    beginning-of-line          # Home
bindkey '^[[F'    end-of-line                # End
bindkey '^[[3~'   delete-char                # Delete
bindkey '^[[A'    up-line-or-search          # Up: search history by prefix
bindkey '^[[B'    down-line-or-search        # Down: search history by prefix

[[ -n ${terminfo[khome]} ]] && bindkey "${terminfo[khome]}" beginning-of-line
[[ -n ${terminfo[kend]}  ]] && bindkey "${terminfo[kend]}"  end-of-line
[[ -n ${terminfo[kdch1]} ]] && bindkey "${terminfo[kdch1]}" delete-char
[[ -n ${terminfo[kcuu1]} ]] && bindkey "${terminfo[kcuu1]}" up-line-or-search
[[ -n ${terminfo[kcud1]} ]] && bindkey "${terminfo[kcud1]}" down-line-or-search

# Accept autosuggestion
bindkey '^ '      autosuggest-accept         # Ctrl+Space
bindkey '^[[C'    forward-char               # Right arrow at end accepts

# ══════════════════════════════════════════════════════════════════
#  PATH
# ══════════════════════════════════════════════════════════════════
typeset -U path  # Deduplicate PATH entries
path=(
  $HOME/.local/bin
  $HOME/bin
  $path
)
export PATH

# ══════════════════════════════════════════════════════════════════
#  ENVIRONMENT
# ══════════════════════════════════════════════════════════════════
export EDITOR='nvim'
export VISUAL='nvim'
export PAGER='less'
export LESS='-R --mouse --wheel-lines=3'

# ══════════════════════════════════════════════════════════════════
#  ALIASES
# ══════════════════════════════════════════════════════════════════

# ── Navigation ───────────────────────────────────────────────────
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'            # Go to previous directory

# ── Listing ──────────────────────────────────────────────────────
# auto = colors and icons only when printing to the terminal, so
# pipes like `ls | grep foo` stay clean
if command -v eza &>/dev/null; then
  alias ls='eza --color=auto --icons=auto --group-directories-first'
  alias ll='eza -la --color=auto --icons=auto --git --group-directories-first'
  alias la='eza -la --color=auto --icons=auto'
  alias lt='eza --tree --color=auto --icons=auto --level=2'
else
  alias ls='ls --color=auto -h'
  alias ll='ls -lah'
  alias la='ls -lah'
fi

# ── Editor ───────────────────────────────────────────────────────
alias v='nvim'
alias vi='nvim'
alias vim='nvim'

# ── Git ──────────────────────────────────────────────────────────
alias g='git'
alias gs='git status'
alias ga='git add'
alias gaa='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gpl='git pull'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gb='git branch'

# ── System ───────────────────────────────────────────────────────
alias df='df -h'
alias du='du -h'
alias free='free -h'
alias ports='ss -tulanp'
alias mem='ps auxf | sort -nr -k 4 | head -10'   # Top 10 memory hogs
alias cpu='ps auxf | sort -nr -k 3 | head -10'   # Top 10 CPU hogs

# ── Safety nets ──────────────────────────────────────────────────
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# ── Package management (CachyOS / Arch) ──────────────────────────
if command -v paru &>/dev/null; then
  alias update='paru -Syu'      # repos + AUR
  alias install='paru -S'
  alias search='paru -Ss'
else
  alias update='sudo pacman -Syu'
  alias install='sudo pacman -S'
  alias search='pacman -Ss'
fi
alias remove='sudo pacman -Rns'

# ── Misc ─────────────────────────────────────────────────────────
alias reload='source ~/.zshrc && echo "Config reloaded ✓"'
alias path='echo $PATH | tr ":" "\n"'
alias clr='clear'
alias h='history | tail -50'
alias hg='history | grep'         # Search history
alias json='python3 -m json.tool' # Pretty-print JSON

# Use bat instead of cat if available
if command -v bat &>/dev/null; then
  alias cat='bat --paging=never'
  alias catp='bat'                   # bat with pager
fi

# ══════════════════════════════════════════════════════════════════
#  FUNCTIONS
# ══════════════════════════════════════════════════════════════════

# Make a directory and cd into it
mkcd() { mkdir -p "$1" && cd "$1" }

# Extract any archive
extract() {
  if [[ -f "$1" ]]; then
    case "$1" in
      *.tar.bz2)   tar xjf "$1"     ;;
      *.tar.gz)    tar xzf "$1"     ;;
      *.tar.xz)    tar xJf "$1"     ;;
      *.tar.zst)   tar xf "$1"      ;;
      *.bz2)       bunzip2 "$1"     ;;
      *.rar)       unrar e "$1"     ;;
      *.gz)        gunzip "$1"      ;;
      *.tar)       tar xf "$1"      ;;
      *.tbz2)      tar xjf "$1"     ;;
      *.tgz)       tar xzf "$1"     ;;
      *.zip)       unzip "$1"       ;;
      *.Z)         uncompress "$1"  ;;
      *.7z)        7z x "$1"        ;;
      *)           echo "'$1' cannot be extracted via extract()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Quick backup of a file
bak() { cp "$1"{,.bak} && echo "Backed up $1 → $1.bak" }

# Show directory size sorted
dsize() { du -sh "${1:-.}"/* | sort -h }

# Search for a process
psg() { ps aux | grep -i "$1" | grep -v grep }

# Quick HTTP server in current dir
serve() { python3 -m http.server "${1:-8000}" }

# ══════════════════════════════════════════════════════════════════
#  OPTIONAL TOOLS (loaded only if installed)
# ══════════════════════════════════════════════════════════════════

# ── FZF ──────────────────────────────────────────────────────────
if command -v fzf &>/dev/null; then
  source <(fzf --zsh)    # Ctrl+R history, Ctrl+T files, Alt+C directories

  export FZF_DEFAULT_OPTS="
    --height=40%
    --layout=reverse
    --border=rounded
    --preview-window=right:60%:wrap
    --color=bg:-1,bg+:#313244,fg:#cdd6f4,fg+:#cdd6f4,hl:#f38ba8,hl+:#f38ba8
    --color=info:#cba6f7,prompt:#cba6f7,pointer:#cba6f7,marker:#a6e3a1,spinner:#cba6f7
    --color=header:#89dceb,border:#89b4fa,gutter:-1"

  if command -v fd &>/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  fi
fi

# ── Zoxide ───────────────────────────────────────────────────────
if command -v zoxide &>/dev/null; then
  eval "$(zoxide init zsh)"
fi

# ══════════════════════════════════════════════════════════════════
#  NVM (lazy-loaded: only starts when you first use nvm/node/npm/npx,
#  which keeps new terminals fast)
# ══════════════════════════════════════════════════════════════════
export NVM_DIR="$HOME/.config/nvm"
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  _nvm_lazy_load() {
    unset -f nvm node npm npx _nvm_lazy_load
    \. "$NVM_DIR/nvm.sh"
    [[ -s "$NVM_DIR/bash_completion" ]] && \. "$NVM_DIR/bash_completion"
  }
  nvm()  { _nvm_lazy_load; nvm "$@" }
  node() { _nvm_lazy_load; node "$@" }
  npm()  { _nvm_lazy_load; npm "$@" }
  npx()  { _nvm_lazy_load; npx "$@" }
fi

# ══════════════════════════════════════════════════════════════════
#  PROMPT — Starship
# ══════════════════════════════════════════════════════════════════
if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
fi

# ══════════════════════════════════════════════════════════════════
#  SYNTAX HIGHLIGHTING — must be the LAST thing sourced
# ══════════════════════════════════════════════════════════════════
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[function]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[arg0]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#cba6f7,italic'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f38ba8,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=#89dceb,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[assign]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#89dceb'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#89dceb'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#6c7086'

if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
elif [[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
