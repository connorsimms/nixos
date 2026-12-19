{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  options.modules.zsh = {
    enable = lib.mkEnableOption "Zsh";
  };

  # Settings, aliases and the prompt live in dotfiles/zsh so they also work
  # without nix (./link.sh zsh). home-manager owns ~/.zshrc here, so it
  # sources the dotfile instead of linking it; the dotfile finds its modules
  # (.config/zsh/) next to itself in the store. Nix supplies the plugins and
  # tool integrations.
  config = lib.mkIf config.modules.zsh.enable {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      # After home-manager's aliases (order 1100), so the dotfile's win.
      initContent = lib.mkOrder 1110 ''
        DOTFILES_NIX=1
        source ${inputs.self}/dotfiles/zsh/.zshrc
      '';
    };

    home.packages = [
      pkgs.eza
      pkgs.bat
    ];
  };
}
