# =============================================================================
# Enhanced ZSH Configuration with Auto-completion
# =============================================================================

# -----------------------------------------------------------------------------
# 1. History Configuration (Enhanced)
# -----------------------------------------------------------------------------
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

# History options
setopt SHARE_HISTORY          # Share history across terminals
setopt HIST_IGNORE_ALL_DUPS   # Remove older duplicates
setopt HIST_IGNORE_SPACE      # Don't save commands starting with space
setopt HIST_REDUCE_BLANKS     # Remove extra blanks
setopt HIST_VERIFY            # Show command with history expansion before running
setopt INC_APPEND_HISTORY     # Add commands as they are typed

# -----------------------------------------------------------------------------
# 2. Completion System (Advanced Auto-complete)
# -----------------------------------------------------------------------------

# Initialize the completion system
autoload -Uz compinit
compinit

# Completion styling
zstyle ':completion:*' menu select                          # Visual menu for selection
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'  # Case-insensitive completion
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"    # Colorful completion
zstyle ':completion:*' group-name ''                        # Group results by category
zstyle ':completion:*:descriptions' format '%F{blue}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{red}-- no matches found --%f'

# Advanced matching
zstyle ':completion:*' completer _complete _match _approximate
zstyle ':completion:*:match:*' original only
zstyle ':completion:*:approximate:*' max-errors 1 numeric

# Better directory navigation
zstyle ':completion:*' special-dirs true

# Cache completions for better performance
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.zsh/cache

# -----------------------------------------------------------------------------
# 3. Key Bindings for Navigation
# -----------------------------------------------------------------------------

# Use vim keybindings (optional - comment out if you prefer emacs)
# bindkey -v

# Arrow keys for history search
bindkey '^[[A' history-beginning-search-backward  # Up arrow
bindkey '^[[B' history-beginning-search-forward   # Down arrow

# Better word navigation
bindkey '^[[1;5C' forward-word    # Ctrl+Right
bindkey '^[[1;5D' backward-word   # Ctrl+Left

# Delete keys
bindkey '^[[3~' delete-char       # Delete
bindkey '^H' backward-delete-char # Backspace

# -----------------------------------------------------------------------------
# 4. Auto-suggestions Configuration
# -----------------------------------------------------------------------------

# Source auto-suggestions plugin
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Auto-suggestion settings - HIGH VISIBILITY for transparent terminals
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#9399b2,bold"  # Brighter gray, bold suggestions
ZSH_AUTOSUGGEST_STRATEGY=(history completion)      # Use both history and completion
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20                 # Don't suggest for long commands

# Accept suggestion with Ctrl+Space or End key
bindkey '^ ' autosuggest-accept           # Ctrl+Space
bindkey '^[[F' autosuggest-accept         # End key
bindkey '^[[1;5F' autosuggest-accept      # Ctrl+End

# Partial acceptance with Ctrl+Right
bindkey '^[[1;5C' forward-word

# -----------------------------------------------------------------------------
# 5. Syntax Highlighting
# -----------------------------------------------------------------------------

# Source syntax highlighting (must be last)
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Syntax highlighting colors - MAXIMUM VISIBILITY for transparent terminals
ZSH_HIGHLIGHT_STYLES[command]='fg=#89b4fa,bold'              # Bright blue commands
ZSH_HIGHLIGHT_STYLES[alias]='fg=#89dceb,bold'                # Bright cyan aliases
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#94e2d5,bold'              # Bright teal builtins
ZSH_HIGHLIGHT_STYLES[function]='fg=#cba6f7,bold'             # Bright purple functions
ZSH_HIGHLIGHT_STYLES[command-substitution]='fg=#f9e2af,bold' # Bright yellow substitution
ZSH_HIGHLIGHT_STYLES[path]='fg=#f5c2e7,underline'            # Bright pink paths
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#a6e3a1,bold' # Bright green options
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#a6e3a1,bold' # Bright green options
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#fab387,bold' # Bright orange
ZSH_HIGHLIGHT_STYLES[arg0]='fg=#89b4fa,bold'                 # Commands in bright blue
ZSH_HIGHLIGHT_STYLES[default]='fg=#e2e2e9'                   # Bright default text
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f38ba8,bold'        # Bright red for errors
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#cba6f7,bold'        # Purple for keywords
ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#89dceb,bold'         # Cyan
ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#89dceb,bold'         # Cyan
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#a6e3a1,italic'         # Green italic
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#f5c2e7,bold'     # Pink separators
ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=#f5c2e7,italic'      # Pink directories
ZSH_HIGHLIGHT_STYLES[assign]='fg=#fab387'                    # Orange assignments
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#f9e2af,bold'          # Yellow redirections
ZSH_HIGHLIGHT_STYLES[comment]='fg=#7f849c,italic'            # Dim comments
ZSH_HIGHLIGHT_STYLES[named-fd]='fg=#fab387'                  # Orange
ZSH_HIGHLIGHT_STYLES[numeric-fd]='fg=#fab387'                # Orange
ZSH_HIGHLIGHT_STYLES[arg0]='fg=#89b4fa,bold'                 # Bright blue

# -----------------------------------------------------------------------------
# 6. Additional Quality of Life Improvements
# -----------------------------------------------------------------------------

# Better command correction
setopt CORRECT                # Suggest corrections for commands
setopt CORRECT_ALL            # Suggest corrections for arguments

# Directory options
setopt AUTO_CD                # Type directory name to cd
setopt AUTO_PUSHD             # Push directories onto stack
setopt PUSHD_IGNORE_DUPS      # Don't duplicate entries
setopt PUSHD_SILENT           # Don't print directory stack

# Glob options
setopt EXTENDED_GLOB          # Extended pattern matching
setopt GLOB_DOTS              # Include dotfiles in glob

# -----------------------------------------------------------------------------
# 7. Useful Aliases
# -----------------------------------------------------------------------------

# Directory navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# List files with colors and icons (if you have exa/eza installed)
if command -v eza &> /dev/null; then
    alias ls='eza --icons --group-directories-first'
    alias ll='eza --icons --group-directories-first -lh'
    alias la='eza --icons --group-directories-first -lah'
    alias tree='eza --tree --icons'
else
    alias ls='ls --color=auto'
    alias ll='ls -lh'
    alias la='ls -lah'
fi

# Safe operations
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'

# Git shortcuts
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'

# -----------------------------------------------------------------------------
# 8. Load Starship Prompt
# -----------------------------------------------------------------------------

eval "$(starship init zsh)"

# -----------------------------------------------------------------------------
# 9. FZF Integration (Optional - Install with: sudo pacman -S fzf)
# -----------------------------------------------------------------------------

# Uncomment if you have fzf installed
# source /usr/share/fzf/key-bindings.zsh
# source /usr/share/fzf/completion.zsh
# export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --preview 'cat {}'"

# -----------------------------------------------------------------------------
# 10. Command-not-found Handler (Optional)
# -----------------------------------------------------------------------------

# Suggest packages when command not found (Arch Linux)
if [[ -f /usr/share/doc/pkgfile/command-not-found.zsh ]]; then
    source /usr/share/doc/pkgfile/command-not-found.zsh
fi

# -----------------------------------------------------------------------------
# End of Configuration
# -----------------------------------------------------------------------------

