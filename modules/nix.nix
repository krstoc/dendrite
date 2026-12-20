{ config, lib, ... }:

let
	cfg = config.dendrite.nix;
in
{
	options.dendrite.nix = {
		enable = lib.mkEnableOption "Nix package manager configuration, i.e. flakes and garbage collection settings";
		experimentalFeatures = lib.mkEnableOption "Flakes and Nix command.";
		garbageCollection = lib.mkEnableOption "Automatic garbage collection via nh.";
	};

	config = lib.mkMerge [
		(lib.mkIf cfg.enable {
			dendrite.nix = {
				experimentalFeatures = lib.mkDefault true;
				garbageCollection = lib.mkDefault true;
			};
		})

		(lib.mkIf cfg.garbageCollection {
			programs.nh = {
		    enable = true;
		    clean = {
		      enable = true;
					# Day 1, 11, 21, 31 of each month
		      dates = "*-*-1/10";
		      extraArgs = "--keep 5 --keep-since 10d";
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

		(lib.mkIf cfg.experimentalFeatures {
			nix.settings.experimental-features = [
				"nix-command"
				"flakes"
			];
		})
	];
}
