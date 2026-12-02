{
  description = "Advent of Code 2026 in Haskell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];

      perSystem = { pkgs, ... }:
        let hp = pkgs.haskellPackages;
        in {
          devShells.default = pkgs.mkShell {
            packages = [ hp.ghc hp.haskell-language-server hp.fourmolu pkgs.just ];
          };
        };
    };
}
