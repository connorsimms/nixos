{
  description = "My NixOS Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixpkgs-sioyek.url = "github:NixOS/nixpkgs/148bab9c1c3c53136ecb44a6ea356a0ed5b39b06";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs =
    inputs:
    let
      inherit (inputs) nixpkgs home-manager;
      lib = import ./lib { inherit inputs; };
    in
    {
      nixosConfigurations = lib.hostsIn ./hosts/nixos lib.mkNixos;
      darwinConfigurations = lib.hostsIn ./hosts/darwin lib.mkDarwin;
      homeConfigurations = lib.forAllSystems (lib.mkHome ./homes/portable.nix);

      formatter = lib.forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);

      packages = lib.forAllSystems (system: {
        home-manager = home-manager.packages.${system}.home-manager;
      });

      devShells = lib.forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShellNoCC {
            packages = [
              pkgs.nixfmt-tree
              pkgs.nixd
            ];
          };
        }
      );
    };
}
