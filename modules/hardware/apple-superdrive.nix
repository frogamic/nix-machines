{ cfg, lib, pkgs, ... }:
{
options.enable = lib.mkEnableOption "Apple external Super Drive work around";

config = lib.mkIf cfg.enable {
		services.udev.extraRules =
	''
	ACTION=="add", ATTRS{idProduct}=="1500", ATTRS{idVendor}=="05ac", DRIVERS=="usb", RUN+="${pkgs.sg3_utils}/bin/sg_raw /dev/$kernel EA 00 00 00 00 00 01"
	'';
	};
}
