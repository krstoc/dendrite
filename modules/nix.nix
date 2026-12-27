{ config, lib, ... }:

let
	cfg = config.dendrite.nix;
in
{
	options.dendrite.nix = {
		experimentalFeatures.enable = lib.mkEnableOption "flakes and Nix command";
		garbageCollection.enable = lib.mkEnableOption "automatic garbage collection via nh";
		buildSettings.enable = lib.mkOption {
			type = lib.types.bool;
			default = false;
			description = "Whether to set maximum number of cores used and derivations which can be built at once.";
		};
	};

	config = lib.mkMerge [
		(lib.mkIf cfg.garbageCollection.enable {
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

		(lib.mkIf cfg.experimentalFeatures.enable {
			nix.settings.experimental-features = [
				"nix-command"
				"flakes"
			];
		})

		(lib.mkIf cfg.buildSettings.enable {
			nix.settings = {
				# Derivations built at once
				max-jobs = lib.mkDefault 2;
				# Cores offered to each build
				cores = lib.mkDefault 2;
			};
		})
	];
}
