{ config, lib, pkgs, dendriteInputs, ... }:

{
	options.dendrite.tealdeer.enable = lib.mkEnableOption "Tealdeer - implementation of tldr in Rust";

	config = lib.mkIf config.dendrite.tealdeer.enable {
		programs.tealdeer = {
	    enable = true;
	    enableAutoUpdates = false;
	  };

	  home.activation.seedTealdeerCache =
	    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
	      pages="${config.xdg.cacheHome}/tealdeer/tldr-pages"
	      if [ ! -d "$pages/pages.en" ]; then
	        run mkdir -p "$pages"
	        run cp -r --no-preserve=mode,timestamps \
	          ${dendriteInputs.tldr-pages}/pages "$pages/pages.en"
	      fi
	    '';
	};
}
