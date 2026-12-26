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
			ewm.enable = false;

			gnome = {
				enable = true;
				extensions = true;
				excludePackages = true;
				disableAccounts = true;
				gpaste.enable = true;
			};
		};

		# displayManager.nix
		displayManager = {
			gdm.enable = true;

			ly = {
				enable = false;
				animation = true;
				keybindings = [ "brightness" "shutdown" ];
			};
		};

		# etc.nix
		boot.enable = true;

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
			enable = true;
			experimentalFeatures = true;
			garbageCollection = true;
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
