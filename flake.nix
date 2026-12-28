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
			# test: cd3c991ff7cd162594358243b41a9c5bbb459745
      inputs.nixpkgs.follows = "nixpkgs";
    };

		tldr-pages = {
			url = "github:tldr-pages/tldr";
			flake = false;
		};
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
		homeModules.default = { ... }: {
			_module.args.dendriteInputs = inputs;
			imports = [ ./home-modules ];
		};

    nixosModules.default = { ... }: {
			_module.args.dendriteInputs = inputs;

      imports = [
        ./modules
        inputs.home-manager.nixosModules.home-manager
        inputs.ewm.nixosModules.default
      ];

			home-manager.sharedModules = [ self.homeModules.default ];
    };
  };
}
