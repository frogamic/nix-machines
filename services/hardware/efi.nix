{ myLib, ... }:
let
	inherit (myLib) myDefault;
in
rec {
	boot.loader.efi = {
		canTouchEfiVariables = true;
		efiSysMountPoint = "/efi";
	};
	fileSystems."${boot.loader.efi.efiSysMountPoint}" = {
		fsType = myDefault "vfat";
	};
}
