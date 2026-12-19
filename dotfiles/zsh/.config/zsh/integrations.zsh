# Completion and tool hooks. home-manager does these on nix hosts.

autoload -Uz compinit && compinit

have zoxide && eval "$(zoxide init zsh)"
have direnv && eval "$(direnv hook zsh)"
have fzf && source <(fzf --zsh 2>/dev/null)
