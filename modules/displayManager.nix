{ pkgs, lib, config, ... }:

let
  cfg = config.dendrite.displayManager;
in
{
  options.dendrite.displayManager = {
    gdm.enable = lib.mkEnableOption "GNOME Display Manager config";

    ly = {
      enable = lib.mkEnableOption "Ly display manager config";

			animation.enable = lib.mkEnableOption "matrix animation in Ly";

      keybindings = lib.mkOption {
        type = lib.types.listOf (lib.types.enum [ "shutdown" "brightness" ]);
        default = [ "shutdown" "brightness" ];
        description = "Which keybindings to define.";
      };
    };
  };

  config = lib.mkMerge [
    {
      assertions = [{
        assertion = !(cfg.gdm.enable && cfg.ly.enable);
        message = "dendrite.displayManager: Enable either gdm or ly, not both.";
      }];
    }

    (lib.mkIf cfg.gdm.enable {
      services.displayManager.gdm.enable = true;
    })

    (lib.mkIf cfg.ly.enable {
      services.displayManager.ly = {
        enable = true;

        settings = lib.mkMerge [
          (lib.mapAttrs (_: lib.mkDefault) {
						# Colors
				    bg = "0x00000000";
				    fg = "0x00FFFFFF";
				    border_fg = "0x00FFFFFF";
				    error_bg = "0x00000000";
				    error_fg = "0x01FF0000";
				    full_color = true;

            # Clock
            clock = "%c";
            bigclock = "en";
            bigclock_12hr = false;
            bigclock_seconds = false;

            # Login box
            blank_box = true;
            hide_borders = false;
            input_len = 34;
            margin_box_h = 2;
            margin_box_v = 1;
            text_in_center = false;
            asterisk = "*";
            default_input = "login";
            lang = "en";

            # Behaviour
            allow_empty_password = true;
            clear_password = true;
            numlock = false;
            save_file_dir = true;
            animation_frame_delay = 5;
            ly_log = "/var/log/ly.log";
          })

					(lib.mkIf cfg.ly.animation.enable (lib.mapAttrs (_: lib.mkDefault) {
						animation = "matrix";
						# Run forever
				    animation_timeout_sec = 0;

						cmatrix_fg = "0x0000FF00";
				    cmatrix_head_col = "0x01FFFFFF";
				    cmatrix_min_codepoint = "0x21";
				    cmatrix_max_codepoint = "0x7B";
					}))

          (lib.mkIf (builtins.elem "shutdown" cfg.ly.keybindings) (lib.mapAttrs (_: lib.mkDefault) {
            shutdown_key = "F1";
            restart_key = "F2";
            #sleep_key = "F3";
            #shutdown_cmd = "${config.systemd.package}/bin/systemctl poweroff";
            #restart_cmd = "${config.systemd.package}/bin/systemctl reboot";
            #sleep_cmd = "${config.systemd.package}/bin/systemctl suspend";
          }))

					(lib.mkIf (!builtins.elem "shutdown" cfg.ly.keybindings) {
						shutdown_key = lib.mkDefault "null";
            restart_key = lib.mkDefault "null";
            sleep_key = lib.mkDefault "null";
					})

          (lib.mkIf (builtins.elem "brightness" cfg.ly.keybindings) (lib.mapAttrs (_: lib.mkDefault) {
            brightness_down_key = "F5";
            brightness_up_key = "F6";
            brightness_down_cmd = "${pkgs.brightnessctl}/bin/brightnessctl -q s 10%-";
            brightness_up_cmd = "${pkgs.brightnessctl}/bin/brightnessctl -q s +10%";
          }))

					(lib.mkIf (!builtins.elem "brightness" cfg.ly.keybindings) {
						brightness_down_key = lib.mkDefault "null";
					  brightness_up_key = lib.mkDefault "null";
					})
        ];
      };
    })
  ];
}
