{ inputs }:
let
  inherit (inputs.nixpkgs) lib;
  hostsDir = ../hosts;
  hostNames = lib.pipe hostsDir [
    builtins.readDir
    (lib.filterAttrs (_: type: type == "directory"))
    builtins.attrNames
  ];
in
lib.genAttrs hostNames (
  hostName:
  lib.nixosSystem {
    specialArgs = { inherit hostName inputs; };
    modules = [
      ./host.nix
      ./home-manager.nix
      ./mkOutOfStoreSymlink.nix
      (hostsDir + "/${hostName}/${hostName}.nix")
    ];
  }
)
