{ config, lib, myLib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption optionals optionalAttrs;
	inherit (myLib) myDefault mkDisableOption;
	cfg = config.mine.wm.sway;
in
{
	options.mine.wm.sway = {
		enable = mkEnableOption "SwayWM with defaults";
		waybar.enable = mkDisableOption "waybar system bar";
	};

	config = mkIf cfg.enable {
		programs = {
			sway = {
				enable = true;
				extraSessionCommands = let
					xkb = config.services.xserver.xkb;
				in ''
					eval $(gnome-keyring-daemon --start)
					export SSH_AUTH_SOCK
					export MOZ_ENABLE_WAYLAND=1
					export MOZ_DBUS_REMOTE=1
					${if xkb ? layout then
						"export XKB_DEFAULT_LAYOUT=\"${xkb.layout}\""
					else ""}
					${if xkb ? options then
						"export XKB_DEFAULT_OPTIONS=\"${xkb.options}\""
					else ""}
					${if xkb ? variant then
						"export XKB_DEFAULT_VARIANT=\"${xkb.variant}\""
					else ""}
				'';
				wrapperFeatures.gtk = true;
				extraPackages = (with pkgs; [
					playerctl
					wob
					acpi
					swayidle
					swaylock
					swaybg
					swaykbdd
					xwayland
					mako
					shikane
					libnotify
					grim
					slurp
					wl-clipboard
					wofi
					alacritty
					glib
					kdePackages.breeze-gtk
					kdePackages.breeze-icons
					quintom-cursor-theme
					pavucontrol
					pamixer
					pulseaudio
					(writeScriptBin "pacycle" (builtins.readFile ../bin/pacycle))
					(writeScriptBin "sway-screenshot" (builtins.readFile ../bin/sway-screenshot))
					(writeScriptBin "sleep-if-battery" (builtins.readFile ../bin/sleep-if-battery))
				]) ++ (optionals cfg.waybar.enable [
					pkgs.waybar
				]);
			};
			seahorse.enable = true;
		};

		fonts.packages = optionals cfg.waybar.enable [
			pkgs.font-awesome_7
		];

		xdg.portal = {
			enable = true;
			xdgOpenUsePortal = true;
			config.common.default = "wlr";
			wlr = {
				enable = true;
				settings.screencast = {
					chooser_type = "simple";
					chooser_cmd = "${pkgs.slurp}/bin/slurp -f %o -or";
				};
			};
			extraPortals = with pkgs; [
				xdg-desktop-portal-gtk
				xdg-desktop-portal-wlr
			];
		};
		services.gnome.gnome-keyring.enable = true;

		environment = rec {
			variables = {
				XCURSOR_THEME = "Quintom_Ink";
				NIXOS_OZONE_WL = 1;
				ELECTRON_OZONE_PLATFORM_HINT = "auto";
			};
			loginShellInit = myDefault ''
				[[ "$(tty)" != '/dev/tty1' ]] || pidof sway > /dev/null || exec sway
			'';
			etc = let
				mkConfig = pkgs.myPkgs.mkConfig config.mine.configDir config.networking.hostName;
			in {
				"sway/config".source = (mkConfig "sway" variables);
				"xdg/swayidle/config".source = (mkConfig "swayidle" {});
				"xdg/shikane/config.toml".source = (mkConfig "shikane" {});
				"xdg/mako/config".source = (mkConfig "mako" {});
				"xdg/wob/wob.ini".source = (mkConfig "wob.ini" {});
				"sway/wallpaper.png".source = ../config/wallpaper.png;
			} // optionalAttrs cfg.waybar.enable {
				"xdg/waybar/config".source = (mkConfig "waybar" {});
				"xdg/waybar/style.css".source = (mkConfig "waybar.css" {});
			};
		};
	};
}
