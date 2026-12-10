{
  description = "buzz FOL development shell";

  nixConfig = {
    extra-substituters = [ "https://cache.bresilla.com/bresilla" ];
    extra-trusted-public-keys = [
      "bresilla:zsecaZYIrjCJQS4AuGPmEVU5PRkiMmB/Mds3KaCzTvE="
    ];
  };

  inputs = {
    fol.url = "github:fol-lang/fol";
    nixpkgs.follows = "fol/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, fol, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };

        nativeLibs = with pkgs; [
          freetype
          harfbuzz
          fontconfig.lib
        ];
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            fol.packages.${system}.default
            pkgs.git-cliff
            pkgs.clang
            pkgs.mold
            pkgs.pkg-config
            pkgs.freetype.dev
            pkgs.harfbuzz.dev
            pkgs.fontconfig.dev
            pkgs.fontconfig.bin
          ] ++ nativeLibs;

          MUSL_CC = pkgs.pkgsMusl.stdenv.cc;
          MUSL_CLANG = pkgs.musl.dev;

          PKG_CONFIG_PATH = pkgs.lib.makeSearchPath "lib/pkgconfig" [
            pkgs.freetype.dev
            pkgs.harfbuzz.dev
            pkgs.fontconfig.dev
          ];
          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath nativeLibs;
        };
      }
    );
}
