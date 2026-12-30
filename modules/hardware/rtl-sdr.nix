{ cfg, lib, pkgs, ... }:
{
	options.enable = lib.mkEnableOption "rtl-sdr support";

	config = lib.mkIf cfg.enable {
		hardware.rtl-sdr.enable = true;

		users.users.me.extraGroups = [ "plugdev" ];

		environment.systemPackages = [
			pkgs.sdrpp
		];
	};
}
