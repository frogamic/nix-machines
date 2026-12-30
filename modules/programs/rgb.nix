{ cfg, lib, ... }:
let
	inherit (lib) mkEnableOption mkIf;
in
{
	options = {
		enable = mkEnableOption "RGB lighting control";
	};

	config = mkIf cfg.enable {
		services.hardware.openrgb.enable = true;
	};
}
