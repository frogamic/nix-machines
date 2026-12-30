{ cfg, config, lib, myLib, ... }:
let
	inherit (lib) mkEnableOption mkIf;
	inherit (myLib) myDefault;
in
{
	options = {
		enable = mkEnableOption "Jovian-nix steam-os like experience";
	};

	config = mkIf cfg.enable {
		jovian = {
			steam = {
				enable = true;
				autoStart = false;
				desktopSession = "plasma";
				user = myDefault config.users.users.me.name;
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
