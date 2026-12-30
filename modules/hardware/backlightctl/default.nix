{ cfg, lib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption;

	backlightctl = pkgs.writeScriptBin "backlightctl" (builtins.readFile ./backlightctl.sh);
in

{
	options.enable = mkEnableOption "Backlight control helper script";

	config = mkIf cfg.enable {
		environment.systemPackages = [
			pkgs.brightnessctl
			backlightctl
		];
	};
}
