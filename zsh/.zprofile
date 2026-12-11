eval "$(/opt/homebrew/bin/brew shellenv)"

# Added by OrbStack: command-line tools and integration
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

# mise: enable tools in login shells (non-interactive too).
eval "$(/opt/homebrew/bin/mise activate zsh --shims)"
