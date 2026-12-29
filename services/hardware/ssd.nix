{ lib, pkgs, ... }:
let
	inherit (pkgs.mylib) myDefault;
in
{
	boot.kernel.sysctl."vm.swappiness" = lib.myDefault 1;
	services.fstrim.enable = lib.myDefault true;
}
