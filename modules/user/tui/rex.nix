{ config, lib, ... }:
{
  options.modules.rex = {
    enable = lib.mkEnableOption "Rex configuration";
  };

  config = lib.mkIf config.modules.rex.enable {
    modules.dotfiles.packages = [ "rex" ];
  };
}
