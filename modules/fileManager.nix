{ pkgs, lib, config, options, ... }:

let
	cfg = config.dendrite.fileManager;
in
{
	options.dendrite.fileManager = {
		nautilus = {
			enable = lib.mkEnableOption "GNOME file manager";

			terminal = lib.mkOption {
				type = upstream.terminal.type;
				default = null;
				example = "kitty";
				description = "Terminal emulator to launch from Nautilus's 'Open in Terminal' context menu entry";
			};
		};
	};

	config = lib.mkIf cfg.nautilus.enable (lib.mkMerge [
		(lib.mkIf cfg.nautilus.enable {
			environment.systemPackages = [ pkgs.nautilus ];
			programs.dconf.enable = true;
			services.gvfs.enable = true;
		})

		(lib.mkIf (cfg.nautilus.terminal != null) {
			programs.nautilus-open-any-terminal = {
        enable = true;
        terminal = cfg.nautilus.terminal;
      };
		})
	]);
}
