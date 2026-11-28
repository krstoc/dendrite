{ inputs, ... }:

{
	imports = [ inputs.ewm.nixosModules.default ];
	programs.ewm.enable = true;
	programs.ewm.withSkia = true;

	systemd.user.services.ewm = {
		path = [
			"/run/wrappers"
			"/etc/profiles/per-user/krstoc"
			"/run/current-system/sw"
		];
	};
}
