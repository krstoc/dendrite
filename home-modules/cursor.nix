{ lib, config, pkgs, ... }:

{
	options.dendrite.cursor.enable = lib.mkEnableOption "Whether to enable Bibata Modern Ice cursor.";

	config = lib.mkIf config.dendrite.cursor.enable {
		home = {
			pointerCursor = {
				enable = true;
				name = "Bibata-Modern-Ice";
				package = pkgs.bibata-cursors;
				size = 22;
				x11.enable = true;
			};
		};
	};
}
