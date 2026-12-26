{ lib, config, pkgs, ... }:

let
	cfg = config.dendrite;
in
{
	options.dendrite = {
		drivers.enable = lib.mkEnableOption "sound, printing, and touchpad support and udisks2";
		fonts.enable = lib.mkEnableOption "font configuration";
		oomd.enable = lib.mkEnableOption "`systemd-oomd` OOM killer and `earlyoom` daemon";
		kmscon.enable = lib.mkEnableOption "Kmscon virtual console";
		nix-ld.enable = lib.mkEnableOption "nix-ld with runtime libraries";
		disableTimeSyncAndLocation = lib.mkOption { # might rename disablePhoningHome in the future
			type = lib.types.bool;
			default = false;
			description = "Disable timesyncd and geoclue2";
		};
	};

	config = lib.mkMerge [
		(lib.mkIf cfg.drivers.enable {
			security.rtkit.enable = true;

			services = {
				# Enable touchpad support (enabled default in most desktopManager).
				libinput.enable = true;

				# Enable CUPS to print documents.
				printing.enable = true;

				# Enable sound with pipewire.
				pulseaudio.enable = false;
				pipewire = {
					enable = true;
					alsa.enable = true;
					alsa.support32Bit = true;
					pulse.enable = true;
				};

				# Mounting and disk management
				udisks2.enable = true;
			};
		})

		(lib.mkIf cfg.fonts.enable {
			fonts = {
		    # Install common fonts.
		    enableDefaultPackages = true;

		    # Additional fonts
		    packages = with pkgs; [
		      adwaita-fonts
					noto-fonts

		      # Emoji support
		      noto-fonts-color-emoji

		      # Programming fonts
		      nerd-fonts.jetbrains-mono
		      nerd-fonts.fira-code
		    ];

		    # Default font preferences
		    fontconfig.defaultFonts = {
		      sansSerif = [ "Adwaita Sans" ];
		      serif = [ "Noto Serif" ];
		      monospace = [ "Adwaita Mono" ];
		    };
			};
		})

		(lib.mkIf cfg.oomd.enable {
			# Systemd-oomd - kill processes when under memory pressure
			systemd.oomd = {
				enable = true;
				enableUserSlices = true;

				settings.OOM = {
					DefaultMemoryPressureLimit = "40%";
					DefaultMemoryPressureDurationSec = "10s";
				};
			};

			systemd.slices."user".sliceConfig.ManagedOOMMemoryPressureLimit = "40%";

			services.earlyoom = {
				enable = true;
				freeMemThreshold = 5;
				freeSwapThreshold = 10;
				extraArgs = [ "--avoid" "^\\.?emacs" "--prefer" "^(\\.?firefox|\\.?chromium|Isolated Web Co|Web Content)" ];
			};
		})

		(lib.mkIf cfg.kmscon.enable {
			services.kmscon = {
	      enable = true;
	      useXkbConfig = true;

	      config = {
					# GPU-accelerated rendering
					hwaccel = true;
					font-name = "Adwaita Mono";
					font-size = 15;
				};
			};
		})

		(lib.mkIf cfg.nix-ld.enable {
			programs.nix-ld = {
				enable = true;
				libraries = with pkgs; [
					glib
					nss
					nspr
					dbus
					atk
					at-spi2-atk
					cups
					gtk3
					pango
					cairo
					libX11
					libXcomposite
					libXdamage
					libXext
					libXfixes
					libXrandr
					libXcursor
					libXinerama
					libXrender
					libXi
					libGL
					mesa
					libxcb
					libxkbcommon
					expat
					systemd
					alsa-lib
					libgbm
					libwebp
					attr
					openssl
					glibc
					gdk-pixbuf
					gmp
					readline
					numactl
					pcre2
					procps
					lz4
					zlib
					libpulseaudio
				];
			};
		})

		(lib.mkIf cfg.disableTimeSyncAndLocation {
			services = {
				# Disable GeoClue location service.
				geoclue2.enable = false;

				# Automatic time synchronization.
				timesyncd.enable = false;
			};
		})
	];
}
