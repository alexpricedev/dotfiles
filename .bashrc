# ----------------- Setup -----------------

# Ensure HOME is set — some launchers (e.g. Conductor) invoke bash with
# HOME unset/empty, which silently breaks every $HOME-derived PATH below.
[ -z "$HOME" ] && export HOME="/Users/$(id -un 2>/dev/null || whoami)"

PROMPT_COMMAND='PS1_CMD1=$(git branch --show-current 2>/dev/null)'; PS1='\[\e[92m\]\u\[\e[0m\]@\[\e[93m\]\h\[\e[0m\]: \[\e[97m\]\w\n\[\e[0;95m\][${PS1_CMD1}]>\[\e[0m\] '

# Add `~/bin` and `~/.local/bin` to the `$PATH`
export PATH="$HOME/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# Rust toolchain (rustup installed with --no-modify-path)
export PATH="$HOME/.cargo/bin:$PATH"

# ----------------- Completion features -----------------

# Enable (installed via: https://repology.org/project/bash-completion/versions)
if [ -f /etc/bash_completion ] && ! shopt -oq posix; then
    . /etc/bash_completion
fi
[[ -r "/usr/local/etc/profile.d/bash_completion.sh" ]] && . "/usr/local/etc/profile.d/bash_completion.sh"

# Configure readline settings (only in interactive shells with line editing enabled)
if [[ $- == *i* ]] && command -v bind &> /dev/null && (set -o | grep -q "emacs.*on\|vi.*on"); then
    # Ignore case during tab completion
    bind "set completion-ignore-case on"

    # Treat hyphens and underscores as equivalent
    bind "set completion-map-case on"

    # Display all matches for ambiguous patterns at first tab press
    bind "set show-all-if-ambiguous on"

    # Show all matches when multiple possible completions exist
    bind "set show-all-if-unmodified on"

    # Add trailing slash when completing symlinks to directories
    bind "set mark-symlinked-directories on"
fi

# ----------------- Misc. -----------------

# Disable silly macos zsh warning
export BASH_SILENCE_DEPRECATION_WARNING=1

# Don’t clear the screen after quitting a manual page.
export MANPAGER='less -X'

# ----------------- Alias -----------------

# Git
alias gb='git branch'
alias gco='git checkout'

# Misc
alias p="cd ~/projects"
alias l="ls -lF"
alias la="ls -laF"
alias ll="la"

# Claude Code on OpenCode Go models, kept apart from the normal ~/.claude login.
# The key lives in the macOS Keychain, never in this repo. Add it once with:
#   security add-generic-password -s opencode-go -a "$USER" -w
claude-oc() {
    local key
    key=$(security find-generic-password -s opencode-go -w 2>/dev/null) || {
        echo "No OpenCode Go key in Keychain. Add it with:" >&2
        echo "  security add-generic-password -s opencode-go -a \"\$USER\" -w" >&2
        return 1
    }
    CLAUDE_CONFIG_DIR="$HOME/.claude-opencode" \
    ANTHROPIC_BASE_URL="https://opencode.ai/inference/go/anthropic" \
    ANTHROPIC_AUTH_TOKEN="$key" \
        claude "$@"
}

# ----------------- Runtimes -----------------
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

# Only load brew if it's available
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
if command -v brew &> /dev/null; then
    eval "$(brew shellenv)"
fi 

export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin

# pnpm
export PNPM_HOME="/Users/alexprice/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Maestro (Mobile E2E tests)
export PATH="$PATH:$HOME/.maestro/bin"
eval "$(/opt/homebrew/bin/brew shellenv)"
if [ -f $(brew --prefix)/etc/bash_completion ]; then source $(brew --prefix)/etc/bash_completion; fi
eval "$(direnv hook bash)"
