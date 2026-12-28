{ pkgs, lib, config, ... }:

let
	cfg = config.dendrite;
in
{
	options.dendrite = {
		bootSettings.enable = lib.mkEnableOption "all magic SysRq keys and deletion of /tmp on every boot";
		removeCitationNotice = lib.mkOption {
			type = lib.types.bool;
			default = false;
			description = "Whether to remove citation notice when using GNU Parallel.";
		};
		enableX = lib.mkEnableOption "X server and remove Xterm";
	};

	config = lib.mkMerge [
		(lib.mkIf cfg.bootSettings.enable (lib.mapAttrsRecursive (_: lib.mkDefault) {
			boot = {
				# Enable all SysRq key combinations.
				kernel.sysctl."kernel.sysrq" = 176;

				# Wipe /tmp at every boot.
				tmp.cleanOnBoot = true;
			};
		}))

		(lib.mkIf cfg.removeCitationNotice {
     	environment.etc."xdg/parallel/will-cite".text = "";
		})

		(lib.mkIf cfg.enableX {
			services.xserver = {
				enable = true;
				excludePackages = [ pkgs.xterm ];
				desktopManager.xterm.enable = false;
			};
		})
	];
}
