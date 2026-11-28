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

	outputs = inputs@{ self, nixpkgs, ... }:
		let
			system = "x86_64-linux";

			nixosConfig = nixpkgs.lib.nixosSystem {
				inherit system;

				specialArgs = {
					inherit inputs;
				};

				modules = [
					./host.nix
					inputs.nixos-partitions.nixosModules.default
					ewm.nixosModules.default
				];
			};

			hostName = nixosConfig.config.systemConfig.hostName;
		in
		{
			nixosConfigurations.${hostName} = nixosConfig;
		};
}
