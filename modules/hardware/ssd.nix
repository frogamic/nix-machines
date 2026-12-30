{ cfg, lib, myLib, ... }:
let
	inherit (myLib) myDefault mkDisableOption;
in
{
	options.enable = mkDisableOption "ssd defaults";

	config = lib.mkIf cfg.enable {
		boot.kernel.sysctl."vm.swappiness" = myDefault 1;
		services.fstrim.enable = myDefault true;
	};
}
