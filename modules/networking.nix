{ config, lib, ... }:

{
	options.dendrite.networking.enable = lib.mkEnableOption "networking configuration";

	config = lib.mkIf config.dendrite.networking.enable {
		networking = {
			firewall.enable = true;

			networkmanager = {
				enable = true;

				settings.connectivity.enabled = false;
			};
		};

		# Restart NetworkManager after exit.
		systemd.services.NetworkManager.serviceConfig.Restart = "always";
	};
}
