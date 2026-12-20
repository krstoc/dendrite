{ config, pkgs, lib, ... }:

{
	options.dendrite.networking.enable = lib.mkEnableOption "networking configuration";

	config = lib.mkIf config.dendrite.networking.enable {
		networking = {
			firewall.enable = true;

			networkmanager.settings = {
				enable = true;

				connectivity.enabled = false;
			};
		};

		# Restart NetworkManager after exit.
		systemd.services.NetworkManager.serviceConfig.Restart = "always";
	};
}
