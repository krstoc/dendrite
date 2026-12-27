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

  dendrite = lib.mapAttrsRecursive (_: lib.mkDefault) {
		# desktopEnvironment.nix
		desktopEnvironment = {
			gnome = {
				enable = true;
				extensions = true;
				excludePackages = true;
				keepPackages = [ ];
				disableAccounts = true;
				gpaste.enable = true;
			};

			ewm.enable = false;
		};

		# displayManager.nix
		displayManager = {
			gdm.enable = true;

			ly = {
				enable = false;
				animation.enable = true;
				keybindings = [ "brightness" "shutdown" ];
			};
		};

		# etc.nix
		bootSettings.enable = true;

		# fileManager.nix
		fileManager = {
			nautilus.enable = true;
			nautilus.terminal = "wezterm";
		};

		# homeManager.nix
		homeManager.sharedModules = [
			../home-modules
		];

		# networking.nix
		networking.enable = true;

		# nix.nix
		nix = {
			experimentalFeatures.enable = true;
			garbageCollection.enable = true;
			buildSettings.enable = true;
		};

		# packages.nix

		# services.nix
    drivers.enable = true;
    fonts.enable = true;
    oomd.enable = true;
    kmscon.enable = true;
    nix-ld.enable = true;
		disableGeoClue = true;
  };
}
