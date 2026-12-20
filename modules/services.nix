{ lib, config, pkgs, ... }:

let
	cfg = config.dendrite;
{
	options.dendrite = {
		drivers.enable = lib.mkEnableOption "sound, printing, and touchpad support";
		kmscon.enable = lib.mkEnableOption "Kmscon virtual console";
		fonts.enable = lib.mkEnableOption "font configuration";
		nix-ld.enable = lib.mkEnableOption "nix-ld with runtime libraries";
		oomd.enable = lib.mkEnableOption "`systemd-oomd` OOM killer and `earlyoom` daemon";
		private-mode ...
	};
	services = {
		# Enable touchpad support (enabled default in most desktopManager).
		libinput.enable = true;

		# Enable CUPS to print documents.
		printing.enable = true;

		# Enable sound with pipewire.
		pulseaudio.enable = false;
		security.rtkit.enable = true;
		pipewire = {
			enable = true;
			alsa.enable = true;
			alsa.support32Bit = true;
			pulse.enable = true;
		};

		# Disable GeoClue location service.
		geoclue2.enable = false;

		# Manage disk permissions with udisks2.
		udisks2.enable = true;

		# Automatic time synchronization.
		timesyncd.enable = true;


		kmscon = {
      enable = true;
			# GPU-accelerated rendering
      config.hwaccel = true;
      useXkbConfig = true;

      config = {
				font-name = "Adwaita Mono";
				font-size = 15;
			};
		};
	};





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
      serif = [ "Adwaita Sans" ];
      monospace = [ "Adwaita Mono" ];
    };
	};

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

	# Systemd-oomd - kill processes when under memory pressure
	systemd.oomd = {
		enable = true;
		enableUserSlices = true;

		settings.OOM = {
			DefaultMemoryPressureLimit = "30%";
			DefaultMemoryPressureDurationSec = "5s";
		};
	};

	services.earlyoom = {
	  enable = true;
	  freeMemThreshold = 5;
	  freeSwapThreshold = 10;
	  extraArgs = [ "--avoid" "(^|/)emacs" "--prefer" "(^|/)(firefox|chromium)" ];
	};
}
