{ cfg, config, lib, pkgs, ... }:
{
	options.enable = lib.mkEnableOption "secureboot support";

	config = lib.mkIf cfg.enable {
		environment.systemPackages = with pkgs; [
			sbctl
			tpm2-tools
		];

		boot = {
			loader.systemd-boot.enable = lib.mkForce false;
			lanzaboote = {
				enable = true;
				pkiBundle = "/var/lib/sbctl";
			};
		};

		mine.impermanence.persistence.directories = [
			config.boot.lanzaboote.pkiBundle
		];
	};
}
