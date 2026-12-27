{ config, lib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption;
	cfg = config.mine.fonts;
in

{
	options.mine.fonts = {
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
