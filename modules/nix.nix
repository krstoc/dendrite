{ config, lib, ... }:

let
	cfg = config.dendrite.nix;
in
{
	options.dendrite.nix = {
		experimentalFeatures.enable = lib.mkEnableOption "flakes and Nix command";
		garbageCollection.enable = lib.mkEnableOption "automatic garbage collection via nh";
	};

	config = lib.mkMerge [
		(lib.mkIf cfg.garbageCollection.enable {
			programs.nh = {
		    enable = true;
		    clean = {
		      enable = true;
					# Day 1, 11, 21, 31 of each month
		      dates = "*-*-1/10";
		      extraArgs = "--keep 15 --keep-since 10d";
		    };
		  };

			systemd.timers.nh-clean.timerConfig = {
				RandomizedDelaySec = "45min";
				Persistent = true;
			};

			systemd.services.nh-clean.serviceConfig = {
				Nice = 19;
				CPUSchedulingPolicy = "idle";
				IOSchedulingClass = "idle";
			};
		})

		(lib.mkIf cfg.experimentalFeatures.enable {
			nix.settings.experimental-features = [
				"nix-command"
				"flakes"
			];
		})
	];
}
