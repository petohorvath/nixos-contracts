{
  description = "Development inputs for nixos-contracts";

  inputs = {
    nix-unit = {
      url = "github:nix-community/nix-unit";
      inputs = {
        nixpkgs.follows = "";
        treefmt-nix.follows = "";
        nix-github-actions.follows = "";
      };
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "";
    };
    # Adapter backends evaluated only by the integration tests.
    agenix = {
      url = "github:ryantm/agenix";
      flake = false;
    };
    agenix-rekey = {
      url = "github:oddlama/agenix-rekey";
      flake = false;
    };
    preservation.url = "github:nix-community/preservation";
  };

  outputs = _: { };
}
