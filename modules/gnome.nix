{ pkgs, ... }:

{
	# Enable the GNOME Desktop Environment.
	services.desktopManager.gnome.enable = true;

	# Disable GNOME online accounts integration.
	services.gnome.gnome-online-accounts.enable = false;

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

	# Make Wezterm the default terminal emulator in Nautilus.
	programs.nautilus-open-any-terminal = {
		enable = true;
		terminal = "wezterm";
	};

	# GNOME extensions.
	environment.systemPackages = with pkgs.gnomeExtensions; [
		appindicator
		quick-settings-audio-panel
		shutdowntimer
		blur-my-shell
		gsconnect
		just-perfection
	];

	programs.dconf.profiles.user.databases = [
		{
			settings = {
				"org/gnome/shell" = {
					disable-user-extensions = false;

					enabled-extensions = with pkgs.gnomeExtensions; [
						appindicator.extensionUuid
						quick-settings-audio-panel.extensionUuid
						shutdowntimer.extensionUuid
						blur-my-shell.extensionUuid
						gsconnect.extensionUuid
						"gpaste-extension@gnome-shell-extensions.gnome.org"
					];
				};
			};
		}
	];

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
}
