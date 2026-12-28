{ inputs, ... }:
{
  imports = [
    inputs.nix-unit.modules.flake.default
    inputs.treefmt-nix.flakeModule
  ];

  perSystem =
    {
      config,
      pkgs,
      system,
      ...
    }:
    {
      treefmt.imports = [ ./treefmt.nix ];
      devShells.default = pkgs.callPackage ./shell.nix {
        treefmtShell = config.treefmt.build.devShell;
      };
      checks = import ./checks.nix { inherit pkgs; };
      nix-unit = {
        package = pkgs.nix-unit;
        # Root flake inputs come from the store; dev/_inputs/ sources are
        # fetched from their lock inside the fixed-output sandbox.
        inputs = builtins.intersectAttrs (import ../flake.nix).inputs inputs;
        allowNetwork = true;
        enableSystemAgnostic = false;
        tests = {
          unit = import ../tests/unit { inherit (inputs) nix-libnet nixpkgs; };
          integration = import ../tests/integration {
            inherit (inputs)
              agenix
              agenix-rekey
              nix-libnet
              nixpkgs
              preservation
              self
              ;
            inherit system;
          };
        };
      };
    };
}
