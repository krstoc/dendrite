{ lib, config, pkgs, ... }:

{
	options.dendrite.chess-tui.enable = lib.mkEnableOption "Chess TUI program with configured engine.";

	config = lib.mkIf config.dendrite.chess-tui.enable {
		home.packages = [ pkgs.chess-tui ];

	  xdg.configFile."chess-tui/config.toml" = {
	    force = true;
	    text = ''
	      engine_path = "${lib.getExe pkgs.stockfish}"
				display_mode = "DEFAULT"
				log_level = "OFF"
				bot_depth = 10
				bot_difficulty = 0
				selected_skin_name = "Default"
				sound_enabled = true
				animations_enabled = false
	    '';
	  };
	};
}
