{ pkgs, ... }:
let
  envUser = builtins.getEnv "USER";
  envHome = builtins.getEnv "HOME";
  username = if envUser != "" then envUser else "csimms";
in
{
  imports = [ ../profiles/base.nix ];

  home = {
    inherit username;
    homeDirectory =
      if envHome != "" then
        envHome
      else
        (if pkgs.stdenv.hostPlatform.isDarwin then "/Users/" else "/home/") + username;
    stateVersion = "26.11";
  };

  programs.home-manager.enable = true;
}
