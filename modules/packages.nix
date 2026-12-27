{ pkgs, ... }:

let
	# Fix manpages in wikiman.
  wikiman-fixed = pkgs.wikiman.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      find . -name man.sh -exec sed -i 's/\$conf_find /\$conf_find -L /g' {} +
    '';
  });

	bleachbit-psutil = pkgs.bleachbit.overridePythonAttrs (old: {
    propagatedBuildInputs = (old.propagatedBuildInputs or []) ++ [
      pkgs.python3Packages.psutil
    ];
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
in
{
	# List packages installed in system profile. To search, run:
	# $ nix search wget
	environment.systemPackages = with pkgs; [
		# Text editors
		emacs-pgtk
		micro
		mousepad
		# Terminal emulator
		wezterm
		# Image
		loupe
		gimp
		pinta
		imagemagick
		converseen
		flameshot
		# Video
		vlc
		#handbrake broken in nixpkgs
		kdePackages.kdenlive
		losslesscut
		# Recording
		satty-screenshot
		satty-screenshot-desktop
		obs-studio
		kooha
		wl-screenrec
		grim
		slurp
		# Audio
		strawberry
		audacity
		cava
		# Document
		kdePackages.okular
		stirling-pdf
		onlyoffice-desktopeditors
		# USB and optical media
		impression
		# Archive
		file-roller
		p7zip
		zip
		unzip
		libarchive
		# Files
		nautilus
		nautilus-python
		fsearch
		menulibre
		seahorse
		ripgrep
		file
		bat
		exiftool
		raider
		# Storage
		dysk
		caligula
		gnome-disk-utility
		gparted
		baobab
		ncdu
		bleachbit-psutil
		# Math
		qalculate-gtk
		# Games
		nbsdgames
		openmw
		the-powder-toy
		tuxpaint
		supertux
		supertuxkart
		cataclysm-dda
		shattered-pixel-dungeon
		tome4
		lincity-ng
		openttd
		keypunch
		gnome-mines
		aisleriot
		daggerfall-unity
		# Chess
		chess-tui
		gnuchess
		stockfish
		# Fastfetch
		fastfetch
		onefetch
		cpufetch
		fetch
		# Terminal screensavers
		cmatrix
		pipes
		# Muuuuu
		cowsay
		# Emulators
		nestopia
		bsnes-hd
		mupen64plus
		dolphin-emu
		# Windows emulation
		wineWow64Packages.stableFull
		winetricks
		bottles
		# Other GUI apps
		cartridges
		gnome-characters
		lutris
		gpaste
		gnome-font-viewer
		# System monitoring
		resources
		btop
		htop
		# AppImage
		appimage-run
		gearlever
		# Utilities
		wl-clipboard
		xdg-terminal-exec
		brightnessctl
		xwayland-satellite
		tree
		rpl
		# Documentation
		tealdeer
		wikiman-fixed
		# Drivers and boot
		mesa-demos
		pciutils
		efibootmgr
		# Programming
		gnumake
		cmake
		nodejs
		nwjs
		subversion
		gcc16
		lua
		python3
		love
		# Web Browsers
		brave-origin
		ungoogled-chromium
		# Downloading
		httrack
		qbittorrent
		# Internet
		element-desktop
		itch
		shortwave
		# Internet utilities
		wget
		curl
		inetutils
		# Unfree packages
		discord # Microslop dahhh
		runelite # free package, but it installs proprietary software (osrs)
		steam
		# Testing
		xeyes
		xprop
		xwininfo
		xxd
		dig
	];

	environment.etc."xdg/parallel/will-cite".text = "";

	programs.wireshark = {
		enable = true;
		package = pkgs.wireshark;  # GUI version; the default is the CLI-only wireshark-cli
	};

	programs.gnupg.agent = {
			enable = true;
			enableSSHSupport = true;
	};

	programs.k3b.enable = true;

	programs.git.enable = true;

	programs.localsend = {
    enable = true;
    openFirewall = true; # Opens TCP port 53317 for LocalSend
  };
}
