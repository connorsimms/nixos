{ inputs }:
let
  inherit (inputs) nixpkgs home-manager darwin;
  inherit (nixpkgs) lib;

  systems = [
    "aarch64-darwin"
    "x86_64-linux"
    "aarch64-linux"
  ];

  mkSystem =
    {
      builder,
      homeManagerModule,
      platform,
    }:
    host:
    builder {
      specialArgs = { inherit inputs; };
      modules = [
        {
          imports = [
            host
            ../modules/bridge
            ../modules/bridge/${platform}
            ../modules/system
            ../modules/system/${platform}
          ];
        }
        homeManagerModule
        { home-manager.extraSpecialArgs = { inherit inputs; }; }
      ];
    };
in
{
  forAllSystems = lib.genAttrs systems;

  hostsIn =
    dir: build:
    lib.mapAttrs'
      (entry: _: {
        name = lib.removeSuffix ".nix" entry;
        value = build (dir + "/${entry}");
      })
      (
        lib.filterAttrs (entry: type: type == "directory" || lib.hasSuffix ".nix" entry) (
          builtins.readDir dir
        )
      );

  mkNixos = mkSystem {
    builder = nixpkgs.lib.nixosSystem;
    homeManagerModule = home-manager.nixosModules.home-manager;
    platform = "linux";
  };

  mkDarwin = mkSystem {
    builder = darwin.lib.darwinSystem;
    homeManagerModule = home-manager.darwinModules.home-manager;
    platform = "darwin";
  };

  mkHome =
    module: system:
    home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      extraSpecialArgs = { inherit inputs; };
      modules = [ module ];
    };
}
