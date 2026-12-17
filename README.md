# ardia-flake
Ardia flake for NixOS.

Flake (no need for any build sources):
```nix
ardia-flake.url = "github:Forrest-O/ardia-flake";
```

Configuration:
```nix
inputs.ardia-flake.packages.${pkgs.stdenv.hostPlatform.system}.ardia
```

For users wanting an <code>appImage</code> version, <code>ardia-appimage</code> is available. For individuals using previous versions of this flake, <code>default</code> exists as a fallback, but may be removed in the future.
