{ pkgs, inputs, system, ... }:

let
  pkgs-unstable = import inputs.pkgs-unstable {
    inherit system;
    config.allowUnfree = true;
  };
  pkgs-pinned = import inputs.pkgs-pinned {
    inherit system;
    config.allowUnfree = true;
  };
in
{
  imports = [
    ./modules/machine-options.nix
    ./profiles/server.nix
    ./profiles/server-linux.nix
    ./profiles/desktop.nix
    ./profiles/desktop-linux.nix
    ./profiles/xremap.nix
    ./profiles/quickshell.nix
    ./profiles/home/home.nix
    ./services/record.nix
    ./services/nixarr.nix
    ./services/trackify.nix
  ];

  config = {
    _module.args = {
      inherit pkgs-unstable;
      inherit pkgs-pinned;
    };

    nixpkgs.config.allowUnfree = true;

    nix.package = pkgs.lixPackageSets.stable.lix;
  };
}