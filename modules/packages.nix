{ config, lib, pkgs, ... }:

let
	# Fix manpages in wikiman.
  wikiman-fixed = pkgs.wikiman.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      find . -name man.sh -exec sed -i 's/\$conf_find /\$conf_find -L /g' {} +
    '';
  });

  satty-screenshot = pkgs.writeShellApplication {
    name = "satty-screenshot";
    runtimeInputs = with pkgs; [ grim slurp satty wl-clipboard ];
    text = ''
      region=$(slurp) || exit 0   # exit quietly if selection is cancelled
      grim -g "$region" - | satty --filename - \
        --copy-command wl-copy \
        --output-filename "$HOME/Pictures/satty-$(date +%Y%m%d-%H%M%S).png"
    '';
  };

  satty-screenshot-desktop = pkgs.makeDesktopItem {
    name = "satty-screenshot";
    desktopName = "Screenshot (Satty)";
    exec = "satty-screenshot";
    icon = "applets-screenshooter";
    categories = [ "Utility" ];
  };

	packages = with pkgs; [
		# Text editors
		micro
		mousepad
		# Terminal emulator
		wezterm
		# Web Browser
		brave-origin
		# Image
		loupe
		pinta
		imagemagick
		# Video
		vlc
		# Recording
		satty-screenshot
		satty-screenshot-desktop
		# Audio
		cava
		# Document
		kdePackages.okular
		# USB and optical media
		impression
		# Archive
		file-roller
		p7zip
		zip
		unzip
		# Files
		nautilus
		fsearch
		tree
		file
		bat
		# Storage
		dysk
		caligula
		gnome-disk-utility
		ncdu
		# Math
		qalculate-gtk
		# Games
		nbsdgames
		gnome-mines
		aisleriot
		# Fastfetch
		fastfetch
		onefetch
		cpufetch
		fetch
		# Terminal screensavers
		cmatrix
		pipes
		# Windows emulation
		bottles
		# System monitoring
		resources
		btop
		# AppImage
		appimage-run
		gearlever
		# Utilities
		gnome-characters
		gnome-font-viewer
		wl-clipboard
		brightnessctl
		pciutils
		# Documentation
		wikiman-fixed
		# Internet utilities
		curl
		inetutils
	];

	cfg = config.dendrite.packages;
in
{
	options.dendrite.packages = {
		enable = lib.mkOption {
			type = lib.types.bool;
			default = false;
			description = "Whether to install Dendrite's packages.";
		};

		exclude = lib.mkOption {
			type = lib.types.listOf lib.types.package;
			default = [ ];
			example = lib.literalExpression "[ pkgs.htop ]";
			description = "Packages which won't be installed, in spite having `dendrite.packages.enable` set to true.";
		};
	};

	config = lib.mkIf cfg.enable {
		environment.systemPackages = lib.subtractLists cfg.exclude packages;

		xdg.terminal-exec = lib.mkIf (!lib.elem pkgs.xdg-terminal-exec cfg.exclude) {
			enable = true;
			settings = {
				default = [ "org.wezfurlong.wezterm.desktop" ];
				exwm = [ "emacsclient.desktop" ];
				ewm = [ "emacsclient.desktop" ];
			};
		};
	};

	# Remove GNU Parallel citation notice.
	environment.etc."xdg/parallel/will-cite".text = "";
}
