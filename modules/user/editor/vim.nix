{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.vim = {
    enable = lib.mkEnableOption "Vim";
  };

  # Plain vim reading ~/.vimrc: programs.vim would wrap it with a generated
  # vimrc of its own.
  config = lib.mkIf config.modules.vim.enable {
    home.packages = [ pkgs.vim ];
    home.sessionVariables = lib.mkIf (!config.modules.neovim.enable) {
      EDITOR = "vim";
      VISUAL = "vim";
    };
    modules.dotfiles.packages = [ "vim" ];
  };
}
