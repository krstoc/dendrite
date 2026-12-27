{ lib, pkgs, ... }:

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
				excludeDefaultApps = true;
				keepDefaultApps = [ ];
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

		cursor.enable = true;
		tealdeer.enable = true;
		chess-tui.enable = false;

		# networking.nix
		networking.enable = true;

		# nix.nix
		nix = {
			experimentalFeatures.enable = true;
			garbageCollection.enable = true;
		};

		# packages.nix
		packages.enable = true;
		packages.exclude = with pkgs; [ ];

		# services.nix
    drivers.enable = true;
    fonts.enable = true;
    oomd.enable = true;
    kmscon.enable = true;
    nix-ld.enable = true;
		disableGeoClue = true;

		# Extra settings
		hardware.graphics.enable32Bit = lib.mkDefault true;
  };
}
