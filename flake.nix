{
  description = "Dendrite";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ewm = {
      url = "https://codeberg.org/ezemtsov/ewm/archive/master.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosModules.default = { ... }: {
      imports = [
        ./modules
				./home-modules
        inputs.home-manager.nixosModules.home-manager
        inputs.ewm.nixosModules.default
      ];
    };
  };
}
