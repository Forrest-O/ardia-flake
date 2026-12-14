# ardia-flake
Ardia flake for NixOS. Up to date as of December 13, 2026.

Flake file (prebuilt, no need for any build sources):
```nix
ardia-flake.url = "github:Forrest-O/ardia-flake";
```

Config file:
```nix
inputs.ardia-flake.packages.${pkgs.stdenv.hostPlatform.system}.default
'''
