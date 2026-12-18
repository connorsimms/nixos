{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.cli.build = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = config.modules.cli.enable;
      description = "Baseline build tools";
    };
  };

  config = lib.mkIf config.modules.cli.build.enable {
    home.packages = [
      pkgs.gnumake
      pkgs.uv
    ];

    home.sessionVariables = {
      CMAKE_EXPORT_COMPILE_COMMANDS = "ON";
      CMAKE_COLOR_DIAGNOSTICS = "ON";
    };
  };
}
