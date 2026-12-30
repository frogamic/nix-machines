{ cfg, config, lib, myLib, ... }:
let
	inherit (myLib) myDefault mkDisableOption;
in
{
	options.enable = mkDisableOption "EFI system support";

	config = lib.mkIf cfg.enable {
		boot.loader.efi = {
			canTouchEfiVariables = true;
			efiSysMountPoint = myDefault "/efi";
		};
		fileSystems."${config.boot.loader.efi.efiSysMountPoint}" = {
			fsType = myDefault "vfat";
		};
	};
}
