{
  config,
  lib,
  inputs,
  ...
}:
{
  options.modules.rex = {
    enable = lib.mkEnableOption "Rex configuration";
  };

  config = lib.mkIf config.modules.rex.enable {
    xdg.configFile."rex/init.lua" = {
      source = inputs.self + "/dotfiles/rex/init.lua";
    };
  };
}
