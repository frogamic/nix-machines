{ config, lib, pkgs, ... }:
let
	inherit (lib) mkEnableOption mkIf;
	inherit (pkgs.mylib) myDefault;
	cfg = config.mine.jovian;
in
{
	options.mine.jovian = {
		enable = mkEnableOption "Jovian-nix steam-os like experience";
	};

	config = mkIf cfg.enable {
		jovian = {
			steam = {
				enable = true;
				autoStart = false;
				desktopSession = "plasma";
				user = lib.myDefault config.users.users.me.name;
			};
			steamos = {
				useSteamOSConfig = false;
				enableBluetoothConfig = true;
				enableEarlyOOM = true; # Probably disable or at least tweak this later for homelabbing
				enableHdmiCecIntegration = true;
				enableSysctlConfig = true;
			};
		};
	};
}
