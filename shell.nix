{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  buildInputs = [
    pkgs.odin
    pkgs.raylib
  ];
  shellHook = ''
    export ODIN_EXTRA_LINKER_FLAGS="-L${pkgs.raylib}/lib"
  '';
}

