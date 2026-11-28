{ config, pkgs, lib, ... }:

{
	options.systemConfig.hostName = lib.mkOption {
    type = lib.types.str;
    description = "Hostname of this computer.";
  };

	config = {
  	networking = {
  		hostName = config.systemConfig.hostName;

  		networkmanager.enable = true;

  		firewall = {
  			enable = true;
  		};
  	};

  	networking.networkmanager.settings = {
  		connectivity = {
  			enabled = false;
  		};
  	};

  	programs.localsend = {
      enable = true;
      openFirewall = true; # Opens TCP port 53317 for LocalSend
    };
	};

	# Enable the OpenSSH daemon.
	# services.openssh = {
	#   enable = ;
	# };

	# networking.wireless.enable = true;	# Enables wireless support via wpa_supplicant.

	# Configure network proxy if necessary
	# networking.proxy.default = "http://user:password@proxy:port/";
	# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

	# Some programs need SUID wrappers, can be configured further or are
	# started in user sessions.
	# programs.mtr.enable = true;

	# Open ports in the firewall.
	# networking.firewall.allowedTCPPorts = [ ... ];
	# networking.firewall.allowedUDPPorts = [ ... ];
	# Or disable the firewall altogether.
	# networking.firewall.enable = false;
}
