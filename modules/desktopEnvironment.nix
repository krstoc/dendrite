{ inputs, config, lib, ... }:

let
  cfg = config.dendrite.desktopEnvironment;
in
{
  imports = [ inputs.ewm.nixosModules.default ];

  options.dendrite.desktopEnvironment = {
		ewm.enable = lib.mkEnableOption "Emacs Wayland Manager";

		gnome = {
			enable = lib.mkEnableOption "GNOME desktop environment";

			extensions = lib.mkEnableOption "Enhancements to GNOME";

			excludePackages = lib.mkOption {
				type = lib.types.bool;
				default = true;
				description = "Whether to remove unnecessary packages which come preinstalled with GNOME";
			};

			disableAccounts = lib.mkOption {
				type = lib.types.bool;
				default = true;
				description = "Disable online accounts feature";
			};

			gpaste.enable = lib.mkEnableOption "GPaste clipboard tracker";
		};
	};

  config = lib.mkMerge [
		(lib.mkIf cfg.ewm.enable {
	    programs.ewm = {
	      enable = true;
	      withSkia = true;
	    };

	    systemd.user.services.ewm.environment.PATH = lib.mkForce (lib.concatStringsSep ":" [
	      "/run/wrappers/bin"
	      "/etc/profiles/per-user/%u/bin"
	      "/run/current-system/sw/bin"
	    ]);
	  })

		(lib.mkIf cfg.gnome.enable {
			services.desktopManager.gnome.enable = true;

			(lib.mkIf cfg.extensions {
				environment.systemPackages = with pkgs.gnomeExtensions; [
					appindicator
					quick-settings-audio-panel
					shutdowntimer
					blur-my-shell
					just-perfection
				];
			});

			(lib.mkIf cfg.excludePackages {
				# Disable pre-installed GNOME apps.
				environment.gnome.excludePackages = with pkgs; [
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
					gnome-screenshot
					gnome-weather
					gnome-calendar
					gnome-text-editor
					gnome-tour
					gnome-logs
					gnome-system-monitor
				];
			})

			(lib.mkIf cfg.disableAccounts {
				# Disable GNOME online accounts integration.
				services.gnome.gnome-online-accounts.enable = false;
			});

			(lib.mkIf cfg.gpaste.enable {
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
			});
		});
	];
}
