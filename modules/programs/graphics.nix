{ cfg, lib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption;
in

{
	options = {
		enable = mkEnableOption "standard graphics app suite";
	};

	config = mkIf cfg.enable {
		environment.systemPackages = (with pkgs; [
			gimp3-with-plugins
			inkscape-with-extensions
			krita
			darktable
			exiftool
			stable.drawio
		]);

		xdg.mime.defaultApplications = {
			"image/x-xcf" = "gimp.desktop";
		};

		mine.impermanence.persistence.user = {
			files = [
				".config/kritadisplayrc"
				".config/kritarc"
			];
			directories = [
				".cache/darktable"
				".config/darktable"
				".config/inkscape"
				".config/GIMP"
				".config/draw.io"
				".local/share/krita"
			];
		};
	};
}
