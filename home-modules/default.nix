{ lib, ... }:

{
	imports = [
		./chess-tui.nix
		./cursor.nix
		./tealdeer.nix
	];

	dendrite = lib.mapAttrsRecursive (_: lib.mkDefault) {
		cursor.enable = true;
		tealdeer.enable = true;
		chess-tui.enable = false;
	};
}
