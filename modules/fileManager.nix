{ pkgs, lib, config, options, ... }:

let
  cfg = config.dendrite.fileManager;
in
{
  options.dendrite.fileManager.nautilus = {
    enable = lib.mkEnableOption "Nautilus, the GNOME file manager";

    terminal = lib.mkOption {
      inherit (options.programs.nautilus-open-any-terminal.terminal) type;
      default = null;
      example = "kitty";
      description = "Terminal emulator for Nautilus's 'Open in Terminal' context menu entry.";
    };
  };

  config = lib.mkMerge [
		(lib.mkIf cfg.nautilus.enable {
			environment.systemPackages = [ pkgs.nautilus ];
			programs.dconf.enable = true;
			# GNOME virtual filesystem for: trash, mounting, and network shares
			services.gvfs.enable = true;

			programs.nautilus-open-any-terminal = lib.mkIf (cfg.nautilus.terminal != null) {
				enable = true;
				terminal = cfg.nautilus.terminal;
			};
		})
	];
}
