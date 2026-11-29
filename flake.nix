{
  description = "Dendrite";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-partitions.url = "github:krstoc/nixos-partitions";

    ewm = {
      url = "https://codeberg.org/ezemtsov/ewm/archive/master.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosModules.default = { ... }: {
      imports = [
        ./modules            # or list your module files explicitly
        inputs.home-manager.nixosModules.home-manager
        inputs.nixos-partitions.nixosModules.default
        inputs.ewm.nixosModules.default
      ];
    };
  };
}
