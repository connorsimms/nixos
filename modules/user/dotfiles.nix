{
  config,
  lib,
  inputs,
  ...
}:
let
  cfg = config.modules.dotfiles;

  linksFor =
    pkg:
    let
      root = ../../dotfiles + "/${pkg}";
    in
    map (
      file:
      let
        rel = lib.removePrefix "./" (lib.path.removePrefix root file);
      in
      {
        name = rel;
        value.source = "${inputs.self}/dotfiles/${pkg}/${rel}";
      }
    ) (lib.filesystem.listFilesRecursive root);
in
{
  options.modules.dotfiles.packages = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    example = [ "tmux" ];
    description = "Directories under dotfiles/ whose files are linked into $HOME.";
  };

  config.home.file = lib.listToAttrs (lib.concatMap linksFor cfg.packages);
}
