{ inputs, config, lib, ... }:

let
  cfg = config.dendrite.desktopEnvironment.ewm;
in
{
  imports = [ inputs.ewm.nixosModules.default ];

  options.dendrite.desktopEnvironment.ewm.enable =
		lib.mkEnableOption "Emacs Wayland Manager";

  config = lib.mkIf cfg.enable {
    programs.ewm = {
      enable = true;
      withSkia = true;
    };

    systemd.user.services.ewm.environment.PATH = lib.mkForce (lib.concatStringsSep ":" [
      "/run/wrappers/bin"
      "/etc/profiles/per-user/%u/bin"
      "/run/current-system/sw/bin"
    ]);
  };
}
