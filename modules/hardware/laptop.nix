{ cfg, lib, pkgs, ... }:
{
	options.enable = lib.mkEnableOption "laptop defaults";

	config = lib.mkIf cfg.enable {
		mine.hardware.backlightctl.enable = true;
		services.tlp.enable = true;
		mine.impermanence.persistence.directories = [
			"/var/lib/tlp"
		];
	};
}
