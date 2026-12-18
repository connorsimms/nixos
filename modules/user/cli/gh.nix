{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.cli.gh = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = config.modules.cli.enable;
      description = "GitHub CLI";
    };
  };

  config = lib.mkIf config.modules.cli.gh.enable {
    modules.cli.git.enable = lib.mkDefault true;

    home.packages = [
      pkgs.gh
    ];
  };
}
