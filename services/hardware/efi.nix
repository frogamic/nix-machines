{ lib, pkgs, ... }:
let
	inherit (pkgs.mylib) myDefault;
in
rec {
	boot.loader.efi = {
		canTouchEfiVariables = true;
		efiSysMountPoint = "/efi";
	};
	fileSystems."${boot.loader.efi.efiSysMountPoint}" = {
		fsType = lib.myDefault "vfat";
	};
}
