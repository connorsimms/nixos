{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.rekordbox = {
    enable = lib.mkEnableOption "Rekordbox";
  };

  config = lib.mkIf config.modules.rekordbox.enable {
    assertions = [
      {
        assertion = pkgs.stdenv.hostPlatform.isDarwin;
        message = "modules.rekordbox is macOS-only";
      }
    ];

    modules.darwin.casks = [ "rekordbox" ];
  };
}
