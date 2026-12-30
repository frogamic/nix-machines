{ cfg, lib, myLib, pkgs, ... }:
{
	options.enable = myLib.mkDisableOption "nitrokey hardware token support";

	config = lib.mkIf cfg.enable {

		hardware.nitrokey.enable = true;

		environment.systemPackages = (with pkgs; [
			opensc
			pcsc-tools
		]) ++ (with pkgs.stable; [
			pynitrokey
			nitrokey-app2
		]);

		services.pcscd = {
			enable = true;
		};
	};
}
