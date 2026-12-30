{ cfg, lib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption optional optionals;
in

{
	options = {
		enable = mkEnableOption "Standard hardware devtool installation";
	};

	config = mkIf cfg.enable {
		environment.systemPackages = (with pkgs; [
			dfu-util
			stable.platformio
		]);

		programs.flashrom.enable = true;

		users.users.me.extraGroups = [ "flashrom" ];
	};
}
