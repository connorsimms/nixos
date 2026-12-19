{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.lsp.clangd = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = config.modules.lsp.enable;
      description = "Clangd (with clang-format and clang-tidy)";
    };
  };

  # clangd reads its user config from ~/Library/Preferences on darwin rather
  # than XDG; clangd-darwin links the same file there.
  config = lib.mkIf config.modules.lsp.clangd.enable {
    home.packages = [ pkgs.clang-tools ];
    modules.dotfiles.packages = [
      "clangd"
    ]
    ++ lib.optional pkgs.stdenv.hostPlatform.isDarwin "clangd-darwin";
  };
}
