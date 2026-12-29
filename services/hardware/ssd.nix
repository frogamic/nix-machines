{ myLib, ... }:
let
	inherit (myLib) myDefault;
in
{
	boot.kernel.sysctl."vm.swappiness" = myDefault 1;
	services.fstrim.enable = myDefault true;
}
