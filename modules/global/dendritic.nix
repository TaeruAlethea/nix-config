{ inputs, lib, ... }:
{
  imports = [
    inputs.flake-file.flakeModules.dendritic
    inputs.flake-file.flakeModules.auto-follow
    inputs.flake-file.flakeModules.tack
    inputs.flake-parts.flakeModules.modules
  ];

  flake-file = {
    description = "Taeru's config flake";

    inputs = {
      nixpkgs.url = lib.mkForce "github:nixos/nixpkgs/nixos-unstable";
      nixpkgs-master.url = "github:nixos/nixpkgs/master";
      nixos-hardware.url = "github:NixOS/nixos-hardware/master";
      # Only needed for Windows Subsystem for Linux
      nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    };
  };

  perSystem = { system, ... }: {
    _module.args = {
      pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-master = import inputs.nixpkgs-master {
        inherit system;
        config.allowUnfree = true;
      };

      programs.tack.enable = true;
    };
  };
}
