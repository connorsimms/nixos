{ config, lib, pkgs, ... }:
{
  options.modules.dolphin = {
    enable = lib.mkEnableOption "dolphin";
  };

  config = lib.mkIf config.modules.dolphin.enable {
    environment.systemPackages = [
      pkgs.kdePackages.dolphin
      pkgs.kdePackages.qtsvg
    ];
    services.udisks2.enable = true;
  };
}
