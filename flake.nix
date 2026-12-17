{
  description = "A Nix flake for the Ardia browser";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          ardia-pkgs = pkgs.callPackage ./package.nix { };
        in
        {
          inherit (ardia-pkgs) ardia ardia-appimage;
          default = ardia-pkgs.ardia;
        });
    };
}
