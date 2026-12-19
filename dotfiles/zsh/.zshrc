# Entry point. Works on its own (history, options, a plain prompt); the
# modules in .config/zsh/ next to this file add the rest, each skipped when
# missing. On nix hosts home-manager sources this with DOTFILES_NIX=1 and
# has already set up completion, integrations and plugins.

have() { command -v "$1" >/dev/null 2>&1; }

# This file's real directory: the repo through a ~/.zshrc symlink, the store
# on nix, ~ for a copy. The modules sit beside it in every case.
zdir=${${(%):-%x}:A:h}/.config/zsh
load() { [[ -r $zdir/$1.zsh ]] && source "$zdir/$1.zsh" }

# History
HISTFILE=${HISTFILE:-$HOME/.zsh_history}
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_SPACE HIST_IGNORE_ALL_DUPS SHARE_HISTORY

# Prompt: the dotfiles theme, or a plain one without it.
PROMPT='%B%3~%b %(?..%F{red})%#%f '
if [[ -r $zdir/functions/prompt_dotfiles_setup ]]; then
  fpath=($zdir/functions $fpath)
  autoload -Uz promptinit && promptinit && prompt dotfiles
fi

# Tool settings (each returns early when its tool is missing)
load tools/bat
load tools/eza

# Done by home-manager on nix hosts. Plugins last: syntax highlighting must
# come after every other widget.
if [[ -z ${DOTFILES_NIX:-} ]]; then
  load integrations
  load plugins
fi

unset zdir
unfunction load have
