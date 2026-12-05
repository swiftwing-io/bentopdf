{
  description = "A basic flake with a shell";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.systems.url = "github:nix-systems/default";
  inputs.flake-utils = {
    url = "github:numtide/flake-utils";
    inputs.systems.follows = "systems";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        pnpm = pkgs.stdenv.mkDerivation rec {
          pname = "pnpm";
          version = "12.16.0";
          src = pkgs.fetchurl {
            url = "https://registry.npmjs.org/@pnpm/exe.linux-x64-musl/-/exe.linux-x64-musl-${version}.tgz";
            hash = "sha256-QN7vgO899YHsINVO/UWFfnfp96QzS/rLzDtAECOlN+Y=";
          };
          dontStrip = true;
          installPhase = "install -Dm755 pnpm $out/bin/pnpm";
        };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.nodejs_24
            pkgs.rclone
            # Fetched from npm registry, not from nixpkgs
            # Revert once nixpkgs has pnpm >= v12.16.0
            pnpm
          ];
        };
      }
    );
}
