{ cfg, config, lib, myLib, pkgs, ... }:
{
	options.enable = myLib.mkDisableOption "pipewire sound support";

	config = lib.mkIf cfg.enable {
		services.pipewire = {
			enable = true;
			alsa.enable = true;
			alsa.support32Bit = true;
			pulse.enable = true;
		};

		security.rtkit.enable = true;

		nixpkgs.config.pipewire = true;

		environment.systemPackages = [
			pkgs.wireplumber
		];

		mine.impermanence.persistence = {
			directories = [
				"/var/lib/alsa"
			];
			user.directories = [
				".config/pulse"
				".local/state/wireplumber"
			];
		};
	};
}
