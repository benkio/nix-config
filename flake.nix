{
  description = "benkio nix configuration flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-darwin.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.11";
    purescript-overlay.url = "github:thomashoneyman/purescript-overlay?rev=0aaa4c2124622bd7d2f58c5758037f97c580ee73";
    nur.url = "github:nix-community/NUR?rev=fb993e86121b76faf5dde868a2b8e2390e4035ca";
    darwin.url = "github:nix-darwin/nix-darwin";
    darwin.inputs.nixpkgs.follows = "nixpkgs-darwin";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";
    abcde.url = "github:poddmo/abcde";
    abcde.inputs.nixpkgs.follows = "nixpkgs";
    blood-nix.url = "github:grisetio/blood-nix";
    blood-nix.inputs.nixpkgs.follows = "nixpkgs";
  };
  nixConfig = {
    experimental-features = "nix-command flakes";
  };

  outputs =
    {
      ...
    }@inputs:
    {
      nixosConfigurations = import ./flake/hosts/nixos/default.nix {
        inherit inputs;
        system = "x86_64-linux";
      };
      darwinConfigurations = import ./flake/hosts/darwin/default.nix {
        inherit inputs;
        system = "aarch64-darwin";
      };
      homeConfigurations =
        (import ./flake/home/nixos.nix {
          inherit inputs;
          system = "x86_64-linux";
        })
        // (import ./flake/home/darwin.nix {
          inherit inputs;
          system = "aarch64-darwin";
        });
    };
}
