# Typed service contracts for one NixOS configuration. The `dev` partition
# supplies development tools, checks, and the `tests` output.
{
  description = "Typed service contracts for one NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    nix-libnet = {
      url = "github:petohorvath/nix-libnet/v0.2.0";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        # Development-only inputs of libnet's own flake.
        treefmt-nix.follows = "";
        nix-unit.follows = "";
      };
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      imports = [ inputs.flake-parts.flakeModules.partitions ];

      partitions.dev = {
        extraInputsFlake = ./dev/_inputs;
        module = ./dev;
      };

      partitionedAttrs = {
        checks = "dev";
        devShells = "dev";
        formatter = "dev";
        tests = "dev";
      };

      flake =
        let
          libnet = inputs.nix-libnet.lib;
        in
        {
          lib = import ./lib { inherit (inputs.nixpkgs) lib; };
          modules.generic.default = import ./modules { inherit libnet; };
          nixosModules = import ./nixos { inherit libnet; };
        };
    };
}
