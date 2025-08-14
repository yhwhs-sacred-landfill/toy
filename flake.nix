{
  description = "Tiny Toybox-as-/bin/sh container";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs   = import nixpkgs { inherit system; };

    toybox = pkgs.pkgsStatic.toybox.overrideAttrs (old: {
      preBuild = (old.preBuild or "") + ''
        echo CONFIG_SH=y > .config
        make oldconfig
      '';
    });

  in {
    packages.${system}.default = pkgs.dockerTools.buildLayeredImage {
      name = "toy";
      tag  = "latest";

      contents = [
        toybox
      ];

      config = {
        Entrypoint = [ "/bin/sh" ];
        WorkingDir = "/";
        Env = [ "PATH=/bin:/usr/bin" ];
      };
    };
  };
}
