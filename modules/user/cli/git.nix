{
  config,
  lib,
  inputs,
  ...
}:
{
  options.modules.cli.git = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = config.modules.cli.enable;
      description = "Git";
    };
  };

  # Settings live in dotfiles/git/.config/git/config so they also work without nix
  # (./link.sh git). home-manager still owns ~/.config/git/config, so other
  # modules can add to programs.git.settings; it includes the dotfile.
  config = lib.mkIf config.modules.cli.git.enable {
    programs.git = {
      enable = true;
      includes = [ { path = "${inputs.self}/dotfiles/git/.config/git/config"; } ];
    };
  };
}
