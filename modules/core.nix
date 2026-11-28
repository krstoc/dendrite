{ config, pkgs, ... }:

{
	boot = {
		# Use systemd-boot as the bootloader.
		loader.systemd-boot.enable = true;

		loader.efi.canTouchEfiVariables = true;

		# Use latest kernel.
		kernelPackages = pkgs.linuxPackages_latest;

		# Enable all SysRq key combinations.
		kernel.sysctl = { "kernel.sysrq" = 1; };
	};

	nix = {
		# Enable Nix experimental features.
		settings.experimental-features = [
			"nix-command"
			"flakes"
		];

		# Replace identical files in /nix/store with links when new path is added.
		# This setting decreases disk space used, but increases build time.
		settings.auto-optimise-store = false;

		# Set how many CPU threads the build process can use.
		settings.max-jobs = "auto";

		# Set how many CPU cores the build process can use.
		# Default value is 0, to use all cores.
		settings.cores = 0;
	};
}
