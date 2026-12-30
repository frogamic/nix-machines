{ cfg, lib, pkgs, myLib, ... } : {
	options.enable = myLib.mkDisableOption "bluetooth";

	config = lib.mkIf cfg.enable {
		hardware.bluetooth.enable = true;
		environment.systemPackages = [
			(pkgs.writeScriptBin "hp" (builtins.readFile ../../bin/headphones))
		];
		mine.impermanence.persistence.directories = [
			"/var/lib/bluetooth"
		];
	};
}
