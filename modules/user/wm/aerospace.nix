{ config, lib, ... }:
{
  options.modules.aerospace = {
    enable = lib.mkEnableOption "Aerospace WM";
  };

  config = lib.mkIf config.modules.aerospace.enable {
    modules.dotfiles.packages = [ "aerospace" ];
  };
}
