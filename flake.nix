{
  description = "My NixOS configuration";

  nixConfig = {
    extra-substituters = [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      "https://mirrors.ustc.edu.cn/nix-channels/store"
      "https://mirror.sjtu.edu.cn/nix-channels/store"
      "https://nix-community.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    nixpkgs-darwin.url = "github:nixos/nixpkgs/nixpkgs-26.05-darwin";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager-darwin = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix-darwin = {
      url = "github:nix-community/stylix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    let
      nixosOutputs = (import ./os/nixos.nix) inputs;

      darwinInputs = inputs // {
        nixpkgs = inputs.nixpkgs-darwin;
        nixpkgs-unstable = inputs.nixpkgs-darwin;
        home-manager = inputs.home-manager-darwin;
        stylix = inputs.stylix-darwin;
      };
      darwinOutputs = (import ./os/darwin.nix) darwinInputs;
    in
    {
      inherit (nixosOutputs) nixosConfigurations;
      inherit (darwinOutputs) darwinConfigurations;

      packages = nixpkgs.lib.genAttrs [ "x86_64-darwin" "aarch64-darwin" ] (system: {
        darwin-rebuild = inputs.nix-darwin.packages.${system}.darwin-rebuild;
      });

      formatter = {
        x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
        x86_64-darwin = inputs.nixpkgs-darwin.legacyPackages.x86_64-darwin.nixfmt-tree;
        aarch64-darwin = inputs.nixpkgs-darwin.legacyPackages.aarch64-darwin.nixfmt-tree;
      };
    };
}
