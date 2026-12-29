nixpkgs: path: extra: import ../lib/importableToAttrs.nix path (file: nixpkgs.callPackage file extra)
