{ lib, config, ... }:

let
	cfg = config.dendrite;
in
{
	options.dendrite = {
		boot.enable = lib.mkEnableOption "All magic SysRq keys and deletion of /tmp on every boot";
	};

	config = lib.mkMerge [
		(lib.mkIf cfg.boot.enable {
			# Enable all SysRq key combinations.
			kernel.sysctl = { "kernel.sysrq" = 1; };

			# Wipe /tmp at every boot.
			boot.tmp.cleanOnBoot = true;
		})
	]
}
