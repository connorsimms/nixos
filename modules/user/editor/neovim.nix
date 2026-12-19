{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.neovim = {
    enable = lib.mkEnableOption "Neovim configuration";
  };

  # Plugins are managed by vim.pack in dotfiles/nvim/.config/nvim/lua/pack.lua,
  # pinned by nvim-pack-lock.json, on every machine. Nix only provides what
  # vim.pack can't: the treesitter parsers (with their matching queries) and
  # the tools plugins call.
  config = lib.mkIf config.modules.neovim.enable {
    modules.vim.enable = lib.mkDefault true;
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      # Load home-manager's generated Lua via the wrapper, leaving
      # ~/.config/nvim/init.lua to the dotfile.
      sideloadInitLua = true;
      plugins = builtins.attrValues pkgs.vimPlugins.nvim-treesitter.grammarPlugins;

      extraPackages = [
        # vim.pack
        pkgs.git
        # snacks picker
        pkgs.fd
        pkgs.ripgrep
      ];
    };

    modules.dotfiles.packages = [ "nvim" ];
  };
}
