{ ... }:
{
  imports = [
    ./darwin.nix
    ./dotfiles.nix
    ./cli
    ./editor
    ./gui
    ./lsp
    ./shell
    ./tui
    ./wm
  ];
}
