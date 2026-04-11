{
  description = ''"Git" git at version control 2026 UIUC CS Sail demo repo'';

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    zig.url = "github:mitchellh/zig-overlay";
  };

  outputs = {self, nixpkgs, flake-utils, ...} @ inputs: let
    overlays = [
      (final: prev: {
        zigpkgs = inputs.zig.packages.${prev.system};
      })
    ];
  in
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs { inherit overlays system; };
        mkApp = program: { type = "app"; inherit program; };
        compiled = name: src: compiler: pkgs.writeShellScript name ''
          TMP=$(mktemp -d)
          trap "rm -rf $TMP" EXIT
          ${compiler} -o $TMP/${name} ${self}/${src} && $TMP/${name}
        '';
      in {
        apps = {
          bash = mkApp "${pkgs.writeShellScript "port1" ''
            ${pkgs.bash}/bin/bash ${self}/port1_england.sh
          ''}";

          ruby = mkApp "${pkgs.writeShellScript "port2" ''
            ${pkgs.ruby}/bin/ruby ${self}/port2_japan.rb
          ''}";

          lua = mkApp "${pkgs.writeShellScript "port3" ''
            ${pkgs.lua}/bin/lua ${self}/port3_brazil.lua
          ''}";

          python = mkApp "${pkgs.writeShellScript "port4" ''
            ${pkgs.python3}/bin/python3 ${self}/port4_france.py
          ''}";

          rust = mkApp "${pkgs.writeShellScript "port5" ''
            TMP=$(mktemp -d)
            trap "rm -rf $TMP" EXIT
            ${pkgs.rustc}/bin/rustc -o $TMP/port5 ${self}/port5_norway.rs && $TMP/port5
          ''}";

          c = mkApp "${pkgs.writeShellScript "port6" ''
            TMP=$(mktemp -d)
            trap "rm -rf $TMP" EXIT
            ${pkgs.gcc}/bin/gcc -o $TMP/port6 ${self}/port6_greece.c && $TMP/port6
          ''}";

          haskell = mkApp "${pkgs.writeShellScript "port7" ''
            ${pkgs.ghc}/bin/runghc ${self}/port7_netherlands.hs
          ''}";

          go = mkApp "${pkgs.writeShellScript "port8" ''
            ${pkgs.go}/bin/go run ${self}/port8_swahili_coast.go
          ''}";

          javascript = mkApp "${pkgs.writeShellScript "port9" ''
            ${pkgs.nodejs}/bin/node ${self}/port9_spain.js
          ''}";

          perl = mkApp "${pkgs.writeShellScript "port10" ''
            ${pkgs.perl}/bin/perl ${self}/port10_italy.pl
          ''}";

          elixir = mkApp "${pkgs.writeShellScript "port11" ''
            ${pkgs.elixir}/bin/elixir ${self}/port11_arabia.ex
          ''}";

          clojure = mkApp "${pkgs.writeShellScript "port12" ''
            ${pkgs.babashka}/bin/bb ${self}/port12_china.clj
          ''}";

          julia = mkApp "${pkgs.writeShellScript "port13" ''
            ${pkgs.julia}/bin/julia ${self}/port13_finland.jl
          ''}";

          kotlin = mkApp "${pkgs.writeShellScript "port14" ''
            TMP=$(mktemp -d)
            trap "rm -rf $TMP" EXIT
            ${pkgs.kotlin}/bin/kotlinc ${self}/port14_hawaii.kt -include-runtime -d $TMP/port14.jar 2>/dev/null
            ${pkgs.jre}/bin/java -jar $TMP/port14.jar
          ''}";

          zig = mkApp "${pkgs.writeShellScript "port15" ''
            TMP=$(mktemp -d)
            trap "rm -rf $TMP" EXIT
            ${pkgs.zigpkgs.master}/bin/zig build-exe -femit-bin=$TMP/port15 ${self}/port15_turkey.zig
            $TMP/port15
          ''}";
        };
      });
}
