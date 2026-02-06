{
  description = "flake for web development with flask and npm";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
        allowUnfree = true;
      in {
        devShell = pkgs.mkShell {
          buildInputs = with pkgs; [
            nodejs_24
            python313Packages.flask
            python313Packages.pandas
            python313Packages.numpy
            uv
            python313
            glib
            zlib
            libGL
            stdenv.cc.cc.lib
          ];
          LD_LIBRARY_PATH = "${pkgs.lib.makeLibraryPath [
            pkgs.stdenv.cc.cc.lib
            pkgs.zlib
            pkgs.libGL
            pkgs.glib.out
            pkgs.fontconfig
          ]}:$LD_LIBRARY_PATH";
        };
      }
    );
}
