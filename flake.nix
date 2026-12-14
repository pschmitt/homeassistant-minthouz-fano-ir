{
  description = "Home Assistant custom component: Minthouz Fano P12L Fan (IR)";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.minthouz_fano
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          minthouz_fano = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          minthouz_fano = pkgs.callPackage ./nix/package.nix { };
          default = self.packages.${system}.minthouz_fano;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
