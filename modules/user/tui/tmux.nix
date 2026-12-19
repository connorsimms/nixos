{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.tmux = {
    enable = lib.mkEnableOption "Tmux";
  };

  # Plain tmux reading ~/.tmux.conf: programs.tmux would also generate
  # ~/.config/tmux/tmux.conf.
  config = lib.mkIf config.modules.tmux.enable {
    home.packages = [ pkgs.tmux ];
    modules.dotfiles.packages = [ "tmux" ];
  };
}
