# zsh-autosuggestions and zsh-syntax-highlighting, from wherever they are
# installed. home-manager does this on nix hosts. Without root, clone them
# into ~/.zsh/<plugin>. First match wins: Homebrew, Debian/Ubuntu,
# Arch/Fedora, ~/.zsh.

local plugin dir
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
  for dir in \
    ${HOMEBREW_PREFIX:-/opt/homebrew}/share/$plugin \
    /usr/share/$plugin \
    /usr/share/zsh/plugins/$plugin \
    $HOME/.zsh/$plugin; do
    if [[ -r $dir/$plugin.zsh ]]; then
      source "$dir/$plugin.zsh"
      break
    fi
  done
done
