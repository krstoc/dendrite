{ lib, config, ... }:

let
	cfg = config.dendrite;
in
{
	options.dendrite = {
		bootSettings.enable = lib.mkEnableOption "all magic SysRq keys and deletion of /tmp on every boot";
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
	];
}
