{ ... }:

{
	services.displayManager.ly = {
		enable = true;
	  settings = {
			# Possible values: none, doom, matrix, colormix, gameoflife
	    animation = "gameoflife";
			# Run animation forever.
	    animation_timeout_sec = 0;
			# Failed logins before the special animation (0 = never).
	    auth_fails = 10;

	    # CMatrix
	    cmatrix_fg = "0x0000FF00";
	    cmatrix_head_col = "0x01FFFFFF";
	    cmatrix_min_codepoint = "0x21";   # e.g. 0x3000 for Japanese
	    cmatrix_max_codepoint = "0x7B";   # e.g. 0x30FF for Japanese

	    # Color mixing
	    colormix_col1 = "0x00FF0000";
	    colormix_col2 = "0x000000FF";
	    colormix_col3 = "0x20000000";

	    # DOOM fire
	    doom_fire_height = 6;          # 1-9
	    doom_fire_spread = 2;          # 0-4
	    doom_top_color = "0x009F2707";
	    doom_middle_color = "0x00C78F17";
	    doom_bottom_color = "0x00FFFFFF";

	    # Game of Life
	    gameoflife_fg = "0x0000FF00";
	    gameoflife_frame_delay = 6;           # lower = faster
	    gameoflife_entropy_interval = 10;     # 0 = pure Conway
	    gameoflife_initial_density = 0.4;     # 0.0-1.0

	    # Clock
	    clock = "%c";
	    bigclock = "en";
	    bigclock_12hr = false;
	    bigclock_seconds = false;

	    # ── Colors (0xSSRRGGBB, see note below) ────
	    bg = "0x00000000";
	    fg = "0x00FFFFFF";
	    border_fg = "0x00FFFFFF";
	    error_bg = "0x00000000";
	    error_fg = "0x01FF0000";
	    full_color = true;

	    # ── Box / layout ───────────────────────────
	    blank_box = true;              # false = transparent box
	    box_title = null;              # text at top of the box
	    hide_borders = false;
	    hide_version_string = false;
	    hide_key_hints = false;        # hides the F1/F2... hints
	    input_len = 34;
	    margin_box_h = 2;
	    margin_box_v = 1;
	    text_in_center = false;        # center the session name
	    initial_info_text = null;      # defaults to hostname
	    asterisk = "*";                # or "0x2022" for a bullet; null hides input
	    default_input = "login";       # info_line | session | login | password
	    lang = "en";

	    # Behavior
	    allow_empty_password = true;
			# Wipe the password after failure.
	    clear_password = true;
	    numlock = false;
			# Remember last user and session.
	    save = true;
			# Minimum refresh rate in miliseconds.
	    min_refresh_delta = 5;

	    # Keybindings for shutting down
			shutdown_key = "F1";
			restart_key = "F2";
			sleep_key = "F3";
			shutdown_cmd = "${pkgs.systemd}/bin/systemctl poweroff";
			restart_cmd  = "${pkgs.systemd}/bin/systemctl reboot";
			sleep_cmd    = "${pkgs.systemd}/bin/systemctl suspend";

	    # Keybindings for controlling brightness
	    brightness_down_key = "F5";
	    brightness_down_cmd = "brightnessctl -q s 10%-";
	    brightness_up_key = "F6";
	    brightness_up_cmd = "brigtnessctl -q s +10%";

	    # Logging
	    ly_log = "/var/log/ly.log";
	    session_log = "ly-session.log";    # Wayland sessions only; null = off
		};
	};
}
