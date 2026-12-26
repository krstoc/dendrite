{
  description = "Dendrite";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ewm = {
      url = "git+https://codeberg.org/ezemtsov/ewm?ref=master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosModules.default = { ... }: {
			_module.args.dendriteInputs = inputs;

      imports = [
        ./modules
        inputs.home-manager.nixosModules.home-manager
        inputs.ewm.nixosModules.default
      ];
    };
  };
}
