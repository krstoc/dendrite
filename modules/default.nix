{ lib, pkgs, ... }:

{
  imports = [
    ./desktopEnvironment.nix
		./displayManager.nix
		./etc.nix
		./fileManager.nix
		./networking.nix
		./nix.nix
		./packages.nix
		./services.nix

		./tempFixes.nix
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
		removeCitationNotice = true;
		fixOwnership = true;
		enableX = false;

		# fileManager.nix
		fileManager = {
			nautilus.enable = true;
			nautilus.terminal = "wezterm";
		};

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
  };

	# Extra settings
	hardware.graphics.enable32Bit = lib.mkDefault true;
}
