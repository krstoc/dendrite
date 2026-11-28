{ pkgs, ... }:

{
  home = {
		pointerCursor = {
			enable = true;
			name = "Bibata-Modern-Ice";
			package = pkgs.bibata-cursors;
			size = 22;
			x11.enable = true;
		};
	};
}
