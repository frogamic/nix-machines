{ cfg, lib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption;
in

{
	options = {
		enable = mkEnableOption "default fonts";
	};

	config = mkIf cfg.enable {
		fonts.packages = with pkgs; [
			twemoji-color-font
			google-fonts
			liberation_ttf
			fira-mono
			vegur
			dejavu_fonts
		];
	};
}
