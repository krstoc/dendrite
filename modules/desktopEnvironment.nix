{ config, lib, pkgs, dendriteInputs, ... }:

let
  cfg = config.dendrite.desktopEnvironment;
in
{
  options.dendrite.desktopEnvironment = {
		ewm.enable = lib.mkEnableOption "Emacs Wayland Manager";

		gnome = {
			enable = lib.mkEnableOption "GNOME desktop environment";

			extensions = lib.mkEnableOption "enhancements to GNOME";

			excludeDefaultApps = lib.mkOption {
				type = lib.types.bool;
				default = true;
				description = "Whether to remove some unnecessary packages which come preinstalled with GNOME.";
			};

			keepDefaultApps = lib.mkOption {
				type = lib.types.listOf lib.types.package;
				default = [ ];
				example = lib.literalExpression "[ pkgs.gnome-calculator pkgs.gnome-maps ]";
				description = "Packages to keep even when `dendrite.desktopEnvironment.gnome.excludeDefaultApps` is true.";
			};

			disableAccounts = lib.mkOption {
				type = lib.types.bool;
				default = true;
				description = "Disable online accounts feature.";
			};

			gpaste.enable = lib.mkEnableOption "GPaste clipboard tracker";
		};
	};

  config = lib.mkMerge [
		(lib.mkIf cfg.ewm.enable {
			nixpkgs.overlays = [ (import "${dendriteInputs.ewm}/nix/overlay.nix") ];

	    programs.ewm = {
	      enable = true;
				emacsPackage = pkgs.emacs31-pwayl.pkgs.withPackages (_: [ config.programs.ewm.package ]);
	    };

			# Fixes cursor display error.
			environment.sessionVariables.SMITHAY_USE_LEGACY = "1";

	    systemd.user.services.ewm.environment.PATH = lib.mkForce (lib.concatStringsSep ":" [
	      "/run/wrappers/bin"
	      "/etc/profiles/per-user/%u/bin"
	      "/run/current-system/sw/bin"
	    ]);
	  })

		(lib.mkIf cfg.gnome.enable (lib.mkMerge [
			{
				services.desktopManager.gnome.enable = true;
			}

			(lib.mkIf cfg.gnome.extensions {
				environment.systemPackages = with pkgs.gnomeExtensions; [
					appindicator
					quick-settings-audio-panel
					shutdowntimer
					blur-my-shell
					just-perfection
				];
			})

			(lib.mkIf cfg.gnome.excludeDefaultApps {
				environment.gnome.excludePackages = lib.subtractLists cfg.gnome.keepDefaultApps (with pkgs; [
					epiphany
					decibels
					showtime
					snapshot
					papers
					yelp
					gnome-console
					gnome-maps
					gnome-music
					gnome-connections
					gnome-calculator
					gnome-weather
					gnome-calendar
					gnome-text-editor
					gnome-tour
					gnome-logs
					gnome-system-monitor
					baobab
					geary
		    ]);
			})

			(lib.mkIf cfg.gnome.disableAccounts {
				services.gnome.gnome-online-accounts.enable = false;
			})

			(lib.mkIf cfg.gnome.gpaste.enable {
				programs.gpaste.enable = true;

				systemd.user.services."org.gnome.GPaste" = {
					description = "GPaste daemon";

					partOf = [ "graphical-session.target" ];
					after = [ "graphical-session.target" ];
					wantedBy = [ "graphical-session.target" ];

					serviceConfig = {
						Type = "dbus";
						BusName = "org.gnome.GPaste";
						ExecStart = "${pkgs.gpaste}/libexec/gpaste/gpaste-daemon";
					};
				};

				systemd.user.services."org.gnome.GPaste.Ui" = {
					description = "GPaste UI";

					serviceConfig = {
						Type = "dbus";
						BusName = "org.gnome.GPaste.Ui";
						ExecStart = "${pkgs.gpaste}/libexec/gpaste/gpaste-ui";
					};
				};

				systemd.user.services."org.gnome.GPaste.Preferences" = {
					description = "GPaste Preferences";

					serviceConfig = {
						Type = "dbus";
						BusName = "org.gnome.GPaste.Preferences";
						ExecStart = "${pkgs.gpaste}/libexec/gpaste/gpaste-preferences --gapplication-service";
					};
				};
			})
		]))
	];
}
