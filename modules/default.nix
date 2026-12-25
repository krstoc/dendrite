{ lib, ... }:

{
  imports = [
    ./desktopEnvironment.nix
		./displayManager.nix
		./etc.nix
		./fileManager.nix
		./homeManager.nix
		./networking.nix
		./nix.nix
		./packages.nix
		./services.nix
  ];

  config.dendrite = lib.mapAttrsRecursive (_: lib.mkDefault) {

		# services.nix
    drivers.enable = true;
    fonts.enable = true;
    oomd.enable = true;
    kmscon.enable = true;
    nix-ld.enable = true;
    disableAutoConnect = false;
  };
}
