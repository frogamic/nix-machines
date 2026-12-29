{ config, lib, myLib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption;
	inherit (myLib) myDefault;
	cfg = config.mine.programs.desktop;
in

{
	options.mine.programs.desktop = {
		enable = mkEnableOption "standard desktop app suite";
	};

	config = mkIf cfg.enable {

		nixpkgs.config.allowUnfreePackages = [
			"discord"
			"discord-unwrapped"
			"discord-canary"
			"discord-canary-unwrapped"
			"obsidian"
		];

		environment = {
			sessionVariables = {
				BROWSER = myDefault "librewolf";
			};
			systemPackages = with pkgs; [
				xdg-utils
				discord-canary
				mpv
				mupdf
				kdePackages.okular
				chromium
				libreoffice
				hunspell
				hunspellDicts.en-au-large
				obsidian
				xfconf
				xfce4-exo
				ristretto
			];
		};

		xdg.mime = {
			defaultApplications = {
				"application/vnd.kde.okular-archive" = "org.kde.okular.desktop";
				"application/pdf" = "okularApplication_pdf.desktop";
				"application/x-pdf" = "okularApplication_pdf.desktop";
				"application/x-gzpdf" = "okularApplication_pdf.desktop";
				"application/x-bzpdf" = "okularApplication_pdf.desktop";
				"application/x-wwf" = "okularApplication_pdf.desktop";
				"application/x-cbz" = "okularApplication_comicbook.desktop";
				"application/epub+zip" = "okularApplication_epub.desktop";
				"application/oxps" = "okularApplication_xps.desktop";
				"application/vnd.ms-xpsdocument" = "okularApplication_xps.desktop";

				"text/html" = "librewolf.desktop";
				"text/xml" = "librewolf.desktop";
				"application/xhtml+xml" = "librewolf.desktop";
				"application/xhtml_xml" = "librewolf.desktop";
				"application/xml" = "librewolf.desktop";
				"application/rdf+xml" = "librewolf.desktop";
				"application/rss+xml" = "librewolf.desktop";
				"application/vnd.mozilla.xul+xml" = "librewolf.desktop";
				"x-scheme-handler/http" = "librewolf.desktop";
				"x-scheme-handler/https" = "librewolf.desktop";

				"image/*" = "org.xfce.ristretto.desktop";

				"inode/directory" = "thunar.desktop";
				"inode/mount-point" = "thunar.desktop";
			};
		};

		programs = {
			thunar = {
				enable = true;
				plugins = with pkgs; [
					thunar-volman
					thunar-archive-plugin
				];
			};
			firefox = {
				enable = true;
				package = pkgs.librewolf;
				policies = {
					disableTelemetry = true;
					disableFirefoxStudies = true;
				};
			};
		};

		services.tumbler.enable = true;

		impermanence.persistence = {
			user = {
				directories = [
					".librewolf"
					".cache/librewolf"
					".config/discord"
					".config/Thunar"
					".config/libreoffice"
				];
			};
		};
	};
}
